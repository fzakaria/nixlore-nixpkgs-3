From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel: 0.18.0 -> 0.20.0
Date: Fri, 14 Dec 2018 10:02:58 +0000
Message-ID: <51783.rc241700695@nixpkgs.nixlore.dev>
In-Reply-To: <51783.rc241643976@nixpkgs.nixlore.dev>
References: <51783@nixpkgs.nixlore.dev> <51783.rc241643976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51783#discussion_r241700695
X-GitHub-Login: Profpatsch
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

Wouldn’t it still be a useful distinction to have both `runJdk` and `buildJdk`, even if they are effectively the same?
