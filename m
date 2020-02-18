From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: 2.0.0 -> 2.7.1 (stable) + 2.0.0 -> 2.8.0-dev.10.0 (dev)
Date: Tue, 18 Feb 2020 12:33:39 +0000
Message-ID: <78475.rc380643465@nixpkgs.nixlore.dev>
In-Reply-To: <78475.patch.1204e44cad3e@nixpkgs.nixlore.dev>
References: <78475@nixpkgs.nixlore.dev> <78475.patch.1204e44cad3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78475#discussion_r380643465
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dart/default.nix b/pkgs/development/interpreters/dart/default.nix
> @@ -72,6 +58,7 @@ stdenv.mkDerivation {
>    meta = {
>      platforms = [ "i686-linux" "x86_64-linux" ];
>      homepage = https://www.dartlang.org/;
> +    maintainers = with maintainers; [ grburst ];

@GRBurst, I think you forgot to use `maintainer` from `stdenv.lib`
```suggestion
    maintainers = with stdenv.lib.maintainers; [ grburst ];
```
