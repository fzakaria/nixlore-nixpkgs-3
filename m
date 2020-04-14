From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.flannel: port to python, unbreak
Date: Tue, 14 Apr 2020 21:55:58 +0000
Message-ID: <85252.rc408459817@nixpkgs.nixlore.dev>
In-Reply-To: <85252.rc408459459@nixpkgs.nixlore.dev>
References: <85252@nixpkgs.nixlore.dev> <85252.rc408459459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85252#discussion_r408459817
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/flannel.nix b/nixos/modules/services/networking/flannel.nix
> @@ -144,6 +144,7 @@ in {
>        description = "Flannel Service";
>        wantedBy = [ "multi-user.target" ];
>        after = [ "network.target" ];
> +      requires = [ "network.target" ];

No, it wasn't required to make the tests pass. Will remove.
