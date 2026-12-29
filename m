From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: disable withRemote by default
Date: Tue, 29 Dec 2026 15:43:29 +0000
Message-ID: <608913.rc5087794223@nixpkgs.nixlore.dev>
In-Reply-To: <608913.rc5087692999@nixpkgs.nixlore.dev>
References: <608913@nixpkgs.nixlore.dev> <608913.rc5087692999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608913#discussion_r5087794223
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-journal-upload.nix b/nixos/tests/systemd-journal-upload.nix
> @@ -15,6 +15,7 @@
>    nodes.server =
>      { lib, nodes, ... }:
>      {
> +      systemd.package = pkgs.systemd.override { withRemote = true; };

makes sense, done
