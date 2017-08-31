From: "afrepues" <afrepues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: gmime3: init at 3.0.1
Date: Thu, 31 Aug 2017 18:01:40 +0000
Message-ID: <28796.rc136406258@nixpkgs.nixlore.dev>
In-Reply-To: <28796.rc136375917@nixpkgs.nixlore.dev>
References: <28796@nixpkgs.nixlore.dev> <28796.rc136375917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28796#discussion_r136406258
X-GitHub-Login: afrepues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8105,6 +8105,8 @@ with pkgs;
>  
>    gmime = callPackage ../development/libraries/gmime { };
>  
> +  gmime3 = callPackage ../development/libraries/gmime/3.0.nix { };

There might be breakage, yes. They have a porting document for migrating code from v2 API to v3 API:

https://github.com/jstedfast/gmime/blob/master/PORTING

E.g.: the notmuch project just went through that, so it has to be checked on a per-project basis.
