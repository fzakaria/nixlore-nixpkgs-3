From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] os-prober: add test and update
Date: Sun, 09 Jun 2019 19:05:19 +0000
Message-ID: <62904.rc291846658@nixpkgs.nixlore.dev>
In-Reply-To: <62904.patch.4cab05598c73@nixpkgs.nixlore.dev>
References: <62904@nixpkgs.nixlore.dev> <62904.patch.4cab05598c73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62904#discussion_r291846658
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/os-prober.nix b/nixos/tests/os-prober.nix
> @@ -0,0 +1,125 @@
> [...]
> +          # curl's tarball, we see what it's trying to download
> +          curl
> +        ];
> +  });
> +
> +  testScript = ''
> +    # hack to add the secondary disk
> +    $machine->{startCommand} = "QEMU_OPTS=\"\$QEMU_OPTS \"${lib.escapeShellArg QEMU_OPTS} ".$machine->{startCommand};

This is sad but would require some relatively large refactoring to be able to cleanly set that from the test file. :+1: for me to merge with the hack for the time being, but maybe add a comment stating that as a todo?
