From: "robinp" <robinp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix java toolchain regression
Date: Mon, 28 Jan 2019 11:19:39 +0000
Message-ID: <54780.rc251373954@nixpkgs.nixlore.dev>
In-Reply-To: <54780.patch.214e08b7e460@nixpkgs.nixlore.dev>
References: <54780@nixpkgs.nixlore.dev> <54780.patch.214e08b7e460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54780#discussion_r251373954
X-GitHub-Login: robinp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8279,6 +8279,8 @@ in
>    bazel = callPackage ../development/tools/build-managers/bazel {
>      inherit (darwin) cctools;
>      inherit (darwin.apple_sdk.frameworks) CoreFoundation CoreServices Foundation;
> +    buildJdk = jdk8;
> +    buildJdkName = "jdk8";

Seems a bit out of context here - it is not guaranteed that concating jdkX with this will result in a valid toolchain name. Could either pass in the full bazel target name for the toolchain, not expose it at all and derive from some version attribute of `buildJdk`, if that's possible?

That said, I don't see how different users of bazel-nix would want to configure their various toolchains, so it is hard to come up with any sensible parameter api.
