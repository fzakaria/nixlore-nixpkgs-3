From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsel: 1.2.0 -> git-2016-09-02
Date: Wed, 21 Sep 2016 19:01:09 +0000
Message-ID: <18774.rc79907917@nixpkgs.nixlore.dev>
In-Reply-To: <18774.patch.4a4fd2747cb3@nixpkgs.nixlore.dev>
References: <18774@nixpkgs.nixlore.dev> <18774.patch.4a4fd2747cb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18774#discussion_r79907917
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xsel/default.nix b/pkgs/tools/misc/xsel/default.nix
> @@ -1,15 +1,29 @@
> [...]
> +    mv $sourceRoot/README{.md,}
> +  '';
>  
> -  meta = {
> -    platforms = stdenv.lib.platforms.unix;
> +  meta = with lib; {
> +    description = "Command-line program for getting and setting the contents of the X selection";
> +    homepage = "http://www.kfish.org/software/xsel";

Could be url instead of string.
