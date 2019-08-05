From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Mon, 05 Aug 2019 00:13:36 +0000
Message-ID: <65283.rc310410682@nixpkgs.nixlore.dev>
In-Reply-To: <65283.rc307458552@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev> <65283.rc307458552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#discussion_r310410682
X-GitHub-Login: infinisil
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

Because you didn't link to it, here is the bug report: https://bugs.x2go.org/cgi-bin/bugreport.cgi?bug=1398

I think you should give `buildFHSUserEnv` a try to get around this restriction for sure. I personally don't want to merge this PR if it screws with `/usr/bin`.
