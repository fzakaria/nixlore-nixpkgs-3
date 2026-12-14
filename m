From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rspamd: disable allow_file_and_shm_inputs for workers
Date: Mon, 14 Dec 2026 19:08:30 +0000
Message-ID: <602421.rc4918660868@nixpkgs.nixlore.dev>
In-Reply-To: <602421.patch.38c1d820c0cc@nixpkgs.nixlore.dev>
References: <602421@nixpkgs.nixlore.dev> <602421.patch.38c1d820c0cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602421#discussion_r4918660868
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rspamd.nix b/nixos/modules/services/mail/rspamd.nix
> @@ -184,6 +184,10 @@ let
>      enabled: socks:
>      concatStringsSep "\n  " (flatten (map (each: "bind_socket = \"${each.rawEntry}\";") socks));
>  
> +  denyFileAndShmInputs = pkgs.writeText "deny-file-and-shm-inputs.inc" ''

Why do you call the option "denyFileAndShmInputs" when the setting it configures is called "allow_file_and_shm_inputs"?
