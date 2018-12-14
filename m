From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel: 0.18.0 -> 0.20.0
Date: Fri, 14 Dec 2018 04:51:14 +0000
Message-ID: <51783.rc241643976@nixpkgs.nixlore.dev>
In-Reply-To: <51783.patch.cb692e6f52f6@nixpkgs.nixlore.dev>
References: <51783@nixpkgs.nixlore.dev> <51783.patch.cb692e6f52f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51783#discussion_r241643976
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8259,10 +8259,6 @@ in
>    bazel = callPackage ../development/tools/build-managers/bazel {
>      inherit (darwin) cctools;
>      inherit (darwin.apple_sdk.frameworks) CoreFoundation CoreServices Foundation;
> -  };
> -  bazel_jdk11 = callPackage ../development/tools/build-managers/bazel {

There might not be a need for the `runJdk` parameter after this.
