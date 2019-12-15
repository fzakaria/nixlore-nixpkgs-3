From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] btpd: init at 0.16, add module
Date: Sun, 15 Dec 2019 20:10:01 +0000
Message-ID: <56279.rc358002437@nixpkgs.nixlore.dev>
In-Reply-To: <56279.patch.69bc12925fab@nixpkgs.nixlore.dev>
References: <56279@nixpkgs.nixlore.dev> <56279.patch.69bc12925fab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56279#discussion_r358002437
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/btpd.nix b/nixos/tests/btpd.nix
> @@ -0,0 +1,16 @@
> [...]
> +    services.btpd.enable = true;
> +  };
> +
> +  testScript = ''
> +    $machine->start;
> +    $machine->waitForUnit("btpd.service");
> +    $machine->waitForOpenPort("6681");
> +    $machine->succeed("btcli -d /var/lib/btpd stat");

This needs to be ported to python: #72828
