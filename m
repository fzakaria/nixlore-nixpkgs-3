From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix java toolchain regression
Date: Mon, 28 Jan 2019 12:43:28 +0000
Message-ID: <54780.rc251398511@nixpkgs.nixlore.dev>
In-Reply-To: <54780.rc251373954@nixpkgs.nixlore.dev>
References: <54780@nixpkgs.nixlore.dev> <54780.rc251373954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54780#discussion_r251398511
X-GitHub-Login: Profpatsch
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

There’s nothing to configure. This is just a codified reminder to change both the jdk and the toolchain when updating bazel.
