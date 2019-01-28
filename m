From: "robinp" <robinp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-specific overrides in bazel 0.21 broke java compilation
Date: Mon, 28 Jan 2019 10:46:44 +0000
Message-ID: <54289.c458081669@nixpkgs.nixlore.dev>
In-Reply-To: <54289@nixpkgs.nixlore.dev>
References: <54289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54289#issuecomment-458081669
X-GitHub-Login: robinp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch so Bazel has 3 set of javas (well described in the well-hidden https://github.com/bazelbuild/bazel/issues/5594#issuecomment-407169981):
- `server`: used to run Bazel itself.
- `host`: used to build tools that are used during the build process. For example, a protobuf-glue-code generator written in Java will be compiled using the host conf.
- `target`: used to run the compilation results eventually.

The current nix config sets the `host` config in the `.bazelrc`, also hardcodes the `server` config in the generated bazel wrapper (controlled by the `runJdk` nix arg). The nix config also sets `buildJdk` as a `buildInput`, so that's what bazel will perceive under the target `@local_jdk//:jdk` (which is the "whatever jdk is on the path" target).

I assume the default `java_toolchain` (which is for the `target` conf) is a non-JDK8 one, that's why the wrong args get passed. Setting

```
build --java_toolchain='@bazel_tools//tools/jdk:toolchain_hostjdk8'
```

fixes it, though we might want to explicitly add

```
build --javabase='@local_jdk//:jdk'
```
for prudency, even if that is the default.

This plus the above mentioned `host`-config `host_javabase` and `host_java_toolchain` should fix it, "once and ∀".

*Edit*: crossposted, thanks!
