From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 17 Jan 2019 06:08:00 +0000
Message-ID: <48637.rc248548358@nixpkgs.nixlore.dev>
In-Reply-To: <48637.rc248543709@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.rc248543709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r248548358
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/elementary.nix b/nixos/modules/services/x11/desktop-managers/elementary.nix
> @@ -0,0 +1,212 @@
> [...]
> +          Useful for GSettings-conditional autostart.
> +
> +          Note that this should be a last resort; patching the package is preferred (see GPaste).
> +        '';
> +        apply = list: list ++
> +        [
> +          pkgs.elementary.elementary-dpms-helper
> +          pkgs.elementary.elementary-settings-daemon # TODO: I shouldn't need to do this

Same goes for the other things in `sessionPath`. And every item that remains should be probably be accompanied with a comment why it is there.
