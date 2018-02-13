From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add plotinus and module
Date: Tue, 13 Feb 2018 21:04:50 +0000
Message-ID: <34919.rc168000329@nixpkgs.nixlore.dev>
In-Reply-To: <34919.patch.16fa6f59f77f@nixpkgs.nixlore.dev>
References: <34919@nixpkgs.nixlore.dev> <34919.patch.16fa6f59f77f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34919#discussion_r168000329
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/plotinus.nix b/nixos/tests/plotinus.nix
> @@ -0,0 +1,28 @@
> [...]
> +    };
> +
> +  testScript =
> +    ''
> +      $machine->waitForX;
> +      $machine->execute("xterm -e 'gnome-calculator' &");
> +      $machine->waitForWindow(qr/Calculator/);
> +      # $machine->sleep(40); # wait until Firefox has finished loading the page

This not needed?
