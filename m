From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-specific overrides in bazel 0.21 broke java compilation
Date: Mon, 28 Jan 2019 11:05:33 +0000
Message-ID: <54289.c458087315@nixpkgs.nixlore.dev>
In-Reply-To: <54289@nixpkgs.nixlore.dev>
References: <54289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54289#issuecomment-458087315
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I pushed my fixes to https://github.com/NixOS/nixpkgs/pull/54780.

I haven’t added `--javabase` yet.

So

```
host_javabase: run tools that are used in the build
host_java_toolchain: build tools that are used in the build
javabase: run java programs built by bazel
java_toolchain: build java programs
```
?
