From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-container: Use new configuration & state directories
Date: Fri, 08 May 2020 16:24:35 +0000
Message-ID: <87268.c625896606@nixpkgs.nixlore.dev>
In-Reply-To: <87268@nixpkgs.nixlore.dev>
References: <87268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87268#issuecomment-625896606
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is only really gonna fix podman etc. for all new NixOS installations.

Existing installations will still stay on `/var/lib/containers`, so podman will still not work properly.

I assume we don't want to only be able to provide podman for all new installations… Instead of making this conditional on `stateVersion`, could we ship some "migrate from `/var/lib/containers -> /var/lib/nixos-containers` code for 1-2 releases (if we can clearly detect nixos-container-generated files?)
