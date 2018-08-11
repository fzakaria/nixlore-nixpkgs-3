From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add derivation for the virtualbox oracle extension pack
Date: Sat, 11 Aug 2018 15:21:34 +0000
Message-ID: <44896.rc209429389@nixpkgs.nixlore.dev>
In-Reply-To: <44896.patch.d2b5e6eafe4e@nixpkgs.nixlore.dev>
References: <44896@nixpkgs.nixlore.dev> <44896.patch.d2b5e6eafe4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44896#discussion_r209429389
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18864,6 +18863,12 @@ with pkgs;
>      headless = true;
>    });
>  
> +  virtualboxExtpack = callPackage ../applications/virtualization/virtualbox/extpack.nix { };
> +
> +  virtualboxWithExtpack = lowPrio (virtualbox.override {

why do we want to have the `lowPrio` here? Just to make it more deterministic if somebody installs both `virtualbox` and `virtualboxWithExtpack` which one will win?
