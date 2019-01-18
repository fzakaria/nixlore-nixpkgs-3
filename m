From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overlays: (partially) recursive merge
Date: Fri, 18 Jan 2019 16:23:24 +0000
Message-ID: <54266.rc249102859@nixpkgs.nixlore.dev>
In-Reply-To: <54266.rc249100066@nixpkgs.nixlore.dev>
References: <54266@nixpkgs.nixlore.dev> <54266.rc249100066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54266#discussion_r249102859
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7996,8 +7996,11 @@ in
>    python37Full = python37.override{x11Support=true;};
>  
>    # pythonPackages further below, but assigned here because they need to be in sync
> +  _merge_pythonPackages = true;

:thinking: this isn't a package, so it shouldn't follow package naming guidelines. This is an attribute lifted out of it's attribute set to prevent evaluations. Maybe `pythonPackages_merge_ = true;` would look better?
