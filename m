From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: disable withRemote by default
Date: Tue, 29 Dec 2026 15:34:06 +0000
Message-ID: <608913.rc5087692999@nixpkgs.nixlore.dev>
In-Reply-To: <608913.patch.967e3dd77096@nixpkgs.nixlore.dev>
References: <608913@nixpkgs.nixlore.dev> <608913.patch.967e3dd77096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608913#discussion_r5087692999
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229153406.hAUlX4OL1EVXoKlqrHmIVQq6A_p8nup3k_5gNhQiwkc@z>

> diff --git a/nixos/tests/systemd-journal-upload.nix b/nixos/tests/systemd-journal-upload.nix
> @@ -15,6 +15,7 @@
>    nodes.server =
>      { lib, nodes, ... }:
>      {
> +      systemd.package = pkgs.systemd.override { withRemote = true; };

Please remove these journal tests then from systemd.nixosTests. We shouldn't add another systemd compilation to testing a systemd update.
