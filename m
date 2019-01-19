From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overlays: (partially) recursive merge
Date: Sat, 19 Jan 2019 11:44:28 +0000
Message-ID: <54266.rc249242784@nixpkgs.nixlore.dev>
In-Reply-To: <54266.rc249100066@nixpkgs.nixlore.dev>
References: <54266@nixpkgs.nixlore.dev> <54266.rc249100066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54266#discussion_r249242784
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7996,8 +7996,11 @@ in
>    python37Full = python37.override{x11Support=true;};
>  
>    # pythonPackages further below, but assigned here because they need to be in sync
> +  _merge_pythonPackages = true;

We are more often use camelCase for functions then for packages.
