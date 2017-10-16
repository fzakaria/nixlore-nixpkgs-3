From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Pipenv, update pew
Date: Mon, 16 Oct 2017 02:06:38 +0000
Message-ID: <30442.rc144742667@nixpkgs.nixlore.dev>
In-Reply-To: <30442.rc144724415@nixpkgs.nixlore.dev>
References: <30442@nixpkgs.nixlore.dev> <30442.rc144724415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30442#discussion_r144742667
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15567,6 +15578,27 @@ in {
>      };
>    };
>  
> +  pipenv = buildPythonPackage rec {

Uhm, I think that the text in the header should be updated then, since it says

> Expressions for Python libraries are supposed to be in `pkgs/development/python-modules/<name>/default.nix`.

If libraries aren't supposed to be in `python-packages.nix` at all, that leaves only cli application...

I presume that if neither cli applications nor libraries are supposed to live in `python-packages.nix`, then this file still exists only for legacy reasons?
