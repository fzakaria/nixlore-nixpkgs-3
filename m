From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improve lib/trivial docstrings & formatting
Date: Thu, 26 Jul 2018 17:22:06 +0000
Message-ID: <44110.rc205537477@nixpkgs.nixlore.dev>
In-Reply-To: <44110.patch.d3daa7f102cc@nixpkgs.nixlore.dev>
References: <44110@nixpkgs.nixlore.dev> <44110.patch.d3daa7f102cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44110#discussion_r205537477
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -69,13 +37,16 @@ rec {
>    and = x: y: x && y;
>  
>    /* bitwise “and” */
> -  bitAnd = builtins.bitAnd or zipIntBits (a: b: if a==1 && b==1 then 1 else 0);
> +  bitAnd = builtins.bitAnd
> +    or zipIntBits (a: b: if a==1 && b==1 then 1 else 0);

Okay!
