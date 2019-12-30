From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/*: Add types to the database module options
Date: Mon, 30 Dec 2019 02:29:32 +0000
Message-ID: <76667.rc361887691@nixpkgs.nixlore.dev>
In-Reply-To: <76667.patch.117e5bd8778a@nixpkgs.nixlore.dev>
References: <76667@nixpkgs.nixlore.dev> <76667.patch.117e5bd8778a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76667#discussion_r361887691
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/memcached.nix b/nixos/modules/services/databases/memcached.nix
> @@ -16,45 +16,46 @@ in
>  
>    options = {
>  
> -    services.memcached = {
> +    services.memcached = with types; {

(nitpick, probably irrelevant) I'm not sure if we actually benefit from adding even more `with ...;` expressions. While I think that those are pretty handy and convenient, I know that especially beginners will have a hard time understanding where a variable is *actually* coming from if it was passed through several expressions using `with ...;`.
