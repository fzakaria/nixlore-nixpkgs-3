From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joker: 0.14.0 -> 0.14.1
Date: Sat, 08 Feb 2020 17:08:26 +0000
Message-ID: <79523.rc376721277@nixpkgs.nixlore.dev>
In-Reply-To: <79523.patch.3ba4b3f4e0aa@nixpkgs.nixlore.dev>
References: <79523@nixpkgs.nixlore.dev> <79523.patch.3ba4b3f4e0aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79523#discussion_r376721277
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/joker/default.nix b/pkgs/development/interpreters/joker/default.nix
> @@ -17,6 +17,8 @@ buildGoModule rec {
>      go generate ./...
>    '';
>  
> +  subPackages = [ "." ];

@ryantm is this a new feature for `buildGoModule`? This is probably not needed if the value is `.`.
