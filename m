From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init gerbera package and reuse mediatomb service
Date: Thu, 12 Mar 2020 20:54:21 +0000
Message-ID: <82429.rc391888341@nixpkgs.nixlore.dev>
In-Reply-To: <82429.rc391854332@nixpkgs.nixlore.dev>
References: <82429@nixpkgs.nixlore.dev> <82429.rc391854332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82429#discussion_r391888341
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mediatomb.nix b/nixos/modules/services/misc/mediatomb.nix
> @@ -206,20 +219,20 @@ in {
>  
>        dataDir = mkOption {
>          type = types.path;
> -        default = "/var/lib/mediatomb";
> +        default = "/var/lib/" + name;

Yes, well this was the intention since it has to be done sooner or later. I'll add it to the release notes to ease the transition.
