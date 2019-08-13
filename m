From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: Don't disable static on curl for git
Date: Tue, 13 Aug 2019 19:19:44 +0000
Message-ID: <66416.rc313569614@nixpkgs.nixlore.dev>
In-Reply-To: <66416.patch.5dc8f21869af@nixpkgs.nixlore.dev>
References: <66416@nixpkgs.nixlore.dev> <66416.patch.5dc8f21869af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66416#discussion_r313569614
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
> @@ -69,6 +69,7 @@ in {
>        haskellStaticAdapter;
>    };
>  
> +  curl = super.curl.overrideAttrs (old: { dontDisableStatic = true; });

Doesn't makeStaticLibraries do this automatically?
