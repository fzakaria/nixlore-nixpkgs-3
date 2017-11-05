From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build Tensorflow from source
Date: Sun, 05 Nov 2017 22:44:28 +0000
Message-ID: <30434.c342012200@nixpkgs.nixlore.dev>
In-Reply-To: <30434@nixpkgs.nixlore.dev>
References: <30434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30434#issuecomment-342012200
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Don't clean environment variables for children processes.
  Needed for Nix compiler wrappers.

You should be able to use `--action_env=VARIABLE` to preserve a given environment variable: https://bazel.build/designs/2016/06/21/environment.html

It might be better to enumerate `NIX_*` variables and add an action_env flag for each, rather than patching bazel to preserve all env vars.

Regarding downloads, generally (that is, assuming the respective build systems are well behaved) you should be able to specify a [repository](https://docs.bazel.build/versions/master/skylark/repository_rules.html) for anything that would need to be downloaded, which you can point at a store path when building as apart of a nix derivation. You can see where I leverage this to point Envoy's build system at third-party dependencies that are built by Nix: https://github.com/NixOS/nixpkgs/blob/30f6d630f1908d05da1d22aff80c489f3c09652d/pkgs/tools/networking/envoy/default.nix#L164-L168

If you can't prevent fetching stuff over the network, that's either a bug in Tensorflow's build system or a bug in Bazel.

I'll see if I can find time to see if I can improve the package, and report any issues upstream.
