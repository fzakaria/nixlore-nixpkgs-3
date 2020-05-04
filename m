From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Add basic test
Date: Mon, 04 May 2020 19:15:30 +0000
Message-ID: <85029.rc419667268@nixpkgs.nixlore.dev>
In-Reply-To: <85029.patch.37676e77cb5a@nixpkgs.nixlore.dev>
References: <85029@nixpkgs.nixlore.dev> <85029.patch.37676e77cb5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85029#discussion_r419667268
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -291,6 +291,7 @@ in
>    syncthing-relay = handleTest ./syncthing-relay.nix {};
>    systemd = handleTest ./systemd.nix {};
>    systemd-analyze = handleTest ./systemd-analyze.nix {};
> +  systemd-boot = handleTestOn ["x86_64-linux"] ./systemd-boot.nix {};

I don't think this is x86_64-linux specific. systemd-boot should work on aarch64, too.
