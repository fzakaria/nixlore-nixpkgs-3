From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add licenses
Date: Thu, 18 Oct 2018 12:48:57 +0000
Message-ID: <48638.rc226290402@nixpkgs.nixlore.dev>
In-Reply-To: <48638.rc226090835@nixpkgs.nixlore.dev>
References: <48638@nixpkgs.nixlore.dev> <48638.rc226090835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48638#discussion_r226290402
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libiodbc/default.nix b/pkgs/development/libraries/libiodbc/default.nix
> @@ -17,9 +17,10 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  meta = {
> +  meta = with stdenv.lib; {
>      description = "iODBC driver manager";
>      homepage = http://www.iodbc.org;
> -    platforms = stdenv.lib.platforms.unix;
> +    platforms = platforms.unix;
> +    license = licenses.bsd3;

Ah thanks for the link to the previous discussion.
Indeed the interpretation of the meta.licenses list remains vague. Is it OR, AND, something else?
Myself I read it as "_here is all the licenses that applies to parts or totality of this project_".
Then it's up to the user to dig deeper if he needs/wants to.

But just like joachifm in the previous PR, I was just raising a question but I'm fine either way. There is no definitive good/bad policy there. :)
