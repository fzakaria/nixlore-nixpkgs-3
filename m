From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Thu, 25 Jul 2019 19:12:54 +0000
Message-ID: <65283.rc307458552@nixpkgs.nixlore.dev>
In-Reply-To: <65283.patch.f0d23b63432d@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev> <65283.patch.f0d23b63432d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#discussion_r307458552
X-GitHub-Login: bjornfor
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

Ugh, is it too difficult to patch that $PATH? I'm not thrilled about the module adding symlinks in /usr/local/bin/.
