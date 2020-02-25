From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/parsoid: fix service by reinstating nodePackages.parsoid
Date: Tue, 25 Feb 2020 09:19:45 +0000
Message-ID: <80998.rc383749134@nixpkgs.nixlore.dev>
In-Reply-To: <80998.patch.9b0a9577f78f@nixpkgs.nixlore.dev>
References: <80998@nixpkgs.nixlore.dev> <80998.patch.9b0a9577f78f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80998#discussion_r383749134
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/parsoid.nix b/nixos/modules/services/misc/parsoid.nix
> @@ -98,8 +98,29 @@ in
>        wantedBy = [ "multi-user.target" ];
>        after = [ "network.target" ];
>        serviceConfig = {
> -        User = "nobody";

Yeah, nobody should be never used actually for services.
