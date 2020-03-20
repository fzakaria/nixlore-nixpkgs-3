From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/graphite: fix + cleanups
Date: Fri, 20 Mar 2020 17:12:44 +0000
Message-ID: <83005.rc395778271@nixpkgs.nixlore.dev>
In-Reply-To: <83005.patch.14ecfd54cad2@nixpkgs.nixlore.dev>
References: <83005@nixpkgs.nixlore.dev> <83005.patch.14ecfd54cad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83005#discussion_r395778271
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/graphite.nix b/nixos/modules/services/monitoring/graphite.nix
> @@ -344,49 +340,6 @@ in {
>        };
>      };
>  
> -    pager = {

Do these services no longer exist upstream?

I think you want to add some `mkRemovedOptionModule` statements for these, so that configs fail with an explanation for any current users.
