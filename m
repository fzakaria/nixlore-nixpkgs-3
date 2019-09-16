From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove dependencies on local-fs.target
Date: Mon, 16 Sep 2019 15:03:53 +0000
Message-ID: <67858.rc324727146@nixpkgs.nixlore.dev>
In-Reply-To: <67858.rc324691619@nixpkgs.nixlore.dev>
References: <67858@nixpkgs.nixlore.dev> <67858.rc324691619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67858#discussion_r324727146
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/triggerhappy.nix b/nixos/modules/services/hardware/triggerhappy.nix
> @@ -102,7 +102,6 @@ in
>  
>      systemd.services.triggerhappy = {
>        wantedBy = [ "multi-user.target" ];
> -      after = [ "local-fs.target" ];

No - as described in the PR description:

Since #61321, local-fs.target is
part of sysinit.target again, meaning units without
`DefaultDependencies=no` will automatically depend on it, and the manually set dependencies can be dropped.

`triggerhappy.service` doesn't set `DefaultDependencies=no` (ususally only some low-level, mostly systemd-internal services do), so it depends on `sysinit.target`, which pulls in `local-fs.target`.
