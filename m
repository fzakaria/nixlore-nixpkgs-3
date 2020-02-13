From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Disable most VM tests
Date: Thu, 13 Feb 2020 20:25:17 +0000
Message-ID: <80036.rc379099333@nixpkgs.nixlore.dev>
In-Reply-To: <80036.patch.2ea4427e3299@nixpkgs.nixlore.dev>
References: <80036@nixpkgs.nixlore.dev> <80036.patch.2ea4427e3299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80036#discussion_r379099333
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -21,298 +21,298 @@ let
> [...]
> -  cfssl = handleTestOn ["x86_64-linux"] ./cfssl.nix {};
> +  #borgbackup = handleTest ./borgbackup.nix {};
> +  #buildbot = handleTest ./buildbot.nix {};
> +  #caddy = handleTest ./caddy.nix {};
> +  #cadvisor = handleTestOn ["x86_64-linux"] ./cadvisor.nix {};
> +  #cassandra = handleTest ./cassandra.nix {};
> +  #ceph-single-node = handleTestOn ["x86_64-linux"] ./ceph-single-node.nix {};
> +  #ceph-multi-node = handleTestOn ["x86_64-linux"] ./ceph-multi-node.nix {};

Ouch. Ceph without tests make me feel queasy.
