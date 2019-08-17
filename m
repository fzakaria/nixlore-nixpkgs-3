From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Minimal: Add top-level for a minimal Python 3 build
Date: Sat, 17 Aug 2019 16:07:29 +0000
Message-ID: <66762.rc314951720@nixpkgs.nixlore.dev>
In-Reply-To: <66762.patch.99e6ca2bdc58@nixpkgs.nixlore.dev>
References: <66762@nixpkgs.nixlore.dev> <66762.patch.99e6ca2bdc58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66762#discussion_r314951720
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8740,6 +8740,15 @@ in
>    python37Full = python37.override{x11Support=true;};
>    python38Full = python38.override{x11Support=true;};
>  
> +  # Minimal versions of Python (built without optional dependencies)
> +  python3Minimal = python3.override {

I suggest having this one in `pythonInterpreters` instead.
