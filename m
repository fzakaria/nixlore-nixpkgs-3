From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make nixos.stateVersion mandatory
Date: Thu, 01 Aug 2019 04:10:19 +0000
Message-ID: <65314.rc309516242@nixpkgs.nixlore.dev>
In-Reply-To: <65314.rc309515895@nixpkgs.nixlore.dev>
References: <65314@nixpkgs.nixlore.dev> <65314.rc309515895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65314#discussion_r309516242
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

Giving it a bit more thought: either that or just add bumping this to the release process checklist, maybe -- definitely need to record the existence of this TODO somewhere at least, though.
