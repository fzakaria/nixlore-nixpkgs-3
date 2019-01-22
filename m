From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refactor pam-u2f: add keysPath, verbose, fix docs about u2f_keys path
Date: Tue, 22 Jan 2019 17:36:11 +0000
Message-ID: <11886.rc249886459@nixpkgs.nixlore.dev>
In-Reply-To: <11886.patch.b5fbc0528d0d@nixpkgs.nixlore.dev>
References: <11886@nixpkgs.nixlore.dev> <11886.patch.b5fbc0528d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11886#discussion_r249886459
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pam-u2f.nix b/nixos/tests/pam-u2f.nix
> @@ -0,0 +1,25 @@
> [...]
> +      };
> +    };
> +
> +  testScript =
> +    ''
> +      $machine->waitForUnit('multi-user.target');
> +      $machine->succeed('egrep "auth sufficient .*u2f.*" /etc/pam.d/ -R ');
> +

nitpick: remove newline.
