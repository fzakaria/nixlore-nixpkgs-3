From: "PapayaJackal" <PapayaJackal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rspamd: disable allow_file_and_shm_inputs for workers
Date: Mon, 14 Dec 2026 21:34:14 +0000
Message-ID: <602421.rc4920568885@nixpkgs.nixlore.dev>
In-Reply-To: <602421.rc4918660868@nixpkgs.nixlore.dev>
References: <602421@nixpkgs.nixlore.dev> <602421.rc4918660868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602421#discussion_r4920568885
X-GitHub-Login: PapayaJackal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rspamd.nix b/nixos/modules/services/mail/rspamd.nix
> @@ -184,6 +184,10 @@ let
>      enabled: socks:
>      concatStringsSep "\n  " (flatten (map (each: "bind_socket = \"${each.rawEntry}\";") socks));
>  
> +  denyFileAndShmInputs = pkgs.writeText "deny-file-and-shm-inputs.inc" ''

To me, it would feel weird to call the file the opposite of what it's actually doing. Sorry, but this is ridiculous nitpicking. Make your own pull request if it bothers you that much. I have better things to spend my time on.
