From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hashi-ui: init at 1.3.8
Date: Sat, 04 Apr 2020 22:16:45 +0000
Message-ID: <84286.rc403540623@nixpkgs.nixlore.dev>
In-Reply-To: <84286.patch.b987b25c7cdb@nixpkgs.nixlore.dev>
References: <84286@nixpkgs.nixlore.dev> <84286.patch.b987b25c7cdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84286#discussion_r403540623
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26448,4 +26448,5 @@ in
>  
>    btcdeb = callPackage ../applications/blockchains/btcdeb {};
>  
> +  hashi-ui = callPackage ../servers/hashi-ui  {};

Since this appears to be a server, maybe it would be better served (ha) under the servers header (alphabetically, please): https://github.com/NixOS/nixpkgs/blob/045384ac98ced4f34b735a9dc56c974759d2d52c/pkgs/top-level/all-packages.nix#L15299

All headers start with `###`, so keep it between `### SERVERS` and `### OS-SPECIFIC`: https://github.com/NixOS/nixpkgs/blob/045384ac98ced4f34b735a9dc56c974759d2d52c/pkgs/top-level/all-packages.nix#L6
