From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/rayfish: init
Date: Fri, 18 Dec 2026 20:55:37 +0000
Message-ID: <601808.rc4983183233@nixpkgs.nixlore.dev>
In-Reply-To: <601808.patch.e2e01861a84c@nixpkgs.nixlore.dev>
References: <601808@nixpkgs.nixlore.dev> <601808.patch.e2e01861a84c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601808#discussion_r4983183233
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218205537.KDMxgYi2txFNORV-pBB6SUAqSUspSkAJ0BhnC0whGWk@z>

> diff --git a/nixos/tests/rayfish.nix b/nixos/tests/rayfish.nix
> @@ -0,0 +1,27 @@
> +{ lib, ... }:
> +{
> +  name = "rayfish";
> +  meta.maintainers = with lib.maintainers; [ malix ];
> +
> +  nodes.machine = {

likely candidate to use the much faster NixOS containers (systemd-nspawn)
