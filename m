From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nspr: patch out timestamp-based impurities
Date: Sun, 17 Mar 2019 19:59:37 +0000
Message-ID: <57552.rc266256230@nixpkgs.nixlore.dev>
In-Reply-To: <57552.patch.699e5d50d30c@nixpkgs.nixlore.dev>
References: <57552@nixpkgs.nixlore.dev> <57552.patch.699e5d50d30c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57552#discussion_r266256230
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nspr/default.nix b/pkgs/development/libraries/nspr/default.nix
> @@ -22,6 +22,10 @@ stdenv.mkDerivation {
>      substituteInPlace configure.in --replace '@executable_path/' "$out/lib/"
>    '';
>  
> +  # Avoid timestamp-based impurity
> +  # Patch proposed upstream on 2019-03-15 to dev-tech-nspr@lists.mozilla.org

I wasn't able to find that message on the archives yet. Is the list moderated?
