From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] gawkextlib: init at unstable
Date: Mon, 02 Dec 2019 02:41:52 +0000
Message-ID: <51721.rc352401037@nixpkgs.nixlore.dev>
In-Reply-To: <51721.rc352399298@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev> <51721.rc352399298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721#discussion_r352401037
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3393,6 +3393,13 @@ in
>      inherit (darwin) locale;
>    };
>  
> +  gawk-with-extensions = callPackage ../tools/text/gawk/gawk-with-extensions.nix {
> +    extensions = let
> +      gawkextlib = callPackage ../tools/text/gawk/gawkextlib.nix {};

ah, okay, reverting. I was trying to avoid polluting top-level
