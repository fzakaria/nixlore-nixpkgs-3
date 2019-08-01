From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make nixos.stateVersion mandatory
Date: Thu, 01 Aug 2019 04:07:43 +0000
Message-ID: <65314.rc309515895@nixpkgs.nixlore.dev>
In-Reply-To: <65314.patch.b6ff51e18cd3@nixpkgs.nixlore.dev>
References: <65314@nixpkgs.nixlore.dev> <65314.patch.b6ff51e18cd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65314#discussion_r309515895
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing.nix b/nixos/lib/testing.nix
> @@ -188,6 +188,7 @@ in rec {
>              networking.hostName = "client";
>              nix.readOnlyStore = false;
>              virtualisation.writableStore = false;
> +            system.stateVersion = "19.09"; # TODO: determine automatically

I think this TODO ought to be resolved before merging this, as otherwise we'll forget it after 19.09 branch-off, and we'll start testing outdated versions of postgresql on the next postgresql bump (or similar thing that would involve bumping stateVersion)
