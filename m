From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Mon, 05 Aug 2019 08:15:30 +0000
Message-ID: <65283.rc310485205@nixpkgs.nixlore.dev>
In-Reply-To: <65283.rc307458552@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev> <65283.rc307458552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#discussion_r310485205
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

Ah thank you for the bug link, I didn't see it go through.
As already mentioned buildFHSUserEnv does not work, because this is not about the `x2go` user, but the actual user account logging in, via standard SSH.
Also the outcome of that bug report should have no effect on this PR, because it's a client-side problem, meaning even if they fix it right now, it would only work on most distributions far in the future, and nobody on Ubuntu 18.04 or stuff like that would ever be able to use it.
