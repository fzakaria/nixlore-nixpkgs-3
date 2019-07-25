From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Thu, 25 Jul 2019 21:14:24 +0000
Message-ID: <65283.rc307504133@nixpkgs.nixlore.dev>
In-Reply-To: <65283.rc307458552@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev> <65283.rc307458552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#discussion_r307504133
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/x2goserver.nix b/nixos/modules/programs/x2goserver.nix
> @@ -0,0 +1,54 @@
> [...]
> +      source = "${pkgs.x2goserver}/bin/x2goprint";
> +      owner = "root";
> +      group = "x2goprint";
> +      setgid = true;
> +    };
> +    # x2goclient sends SSH commands with preset PATH set to
> +    # "/usr/local/bin;/usr/bin;/bin". Since we cannot filter arbitrary ssh
> +    # commands, we have to make the following executables available.

Sadly I think this cannot be patched on the server side (unless there is a generic way to e.g. apply regex to SSH commands, but that's probably even uglier), and the PATH is hardcoded in the client in all distributions and versions.
Also, this is probably more fragile than linking the whole /run/current-system/sw/bin but I'm not 100% sure I got all used executables.
