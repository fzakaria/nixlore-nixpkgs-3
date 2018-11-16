From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mininet: init at 2.3.0d4
Date: Fri, 16 Nov 2018 10:58:24 +0000
Message-ID: <41261.rc234165998@nixpkgs.nixlore.dev>
In-Reply-To: <41261.rc234127057@nixpkgs.nixlore.dev>
References: <41261@nixpkgs.nixlore.dev> <41261.rc234127057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41261#discussion_r234165998
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/mininet.nix b/nixos/modules/programs/mininet.nix
> @@ -0,0 +1,40 @@
> [...]
> +        --prefix PATH : "${generatedPath}"
> +
> +      makeWrapper ${pyEnv}/bin/mn $out/bin/mn
> +
> +      # mn errors out without a telnet binary
> +      # pkgs.telnet brings an undesired ifconfig into PATH see #43105
> +      # so we wrap it here instead
> +      makeWrapper ${pkgs.telnet}/bin/telnet $out/bin/telnet

Did you get a notification on resolution ? I marked it resolved (maybe too soon) because I fixed it locally.
