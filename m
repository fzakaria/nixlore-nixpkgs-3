From: "bdarnell" <bdarnell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockroachdb: create service
Date: Sun, 15 Apr 2018 19:34:46 +0000
Message-ID: <38665.rc181594185@nixpkgs.nixlore.dev>
In-Reply-To: <38665.patch.79fbbb3f7e7a@nixpkgs.nixlore.dev>
References: <38665@nixpkgs.nixlore.dev> <38665.patch.79fbbb3f7e7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38665#discussion_r181594185
X-GitHub-Login: bdarnell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cockroachdb.nix b/nixos/tests/cockroachdb.nix
> @@ -0,0 +1,24 @@
> [...]
> +      };
> +  };
> +
> +  testScript = ''
> +    startAll;
> +
> +    $master->waitForUnit("cockroachdb");
> +    $master->sleep(10); # Hopefully this is long enough!!

If you put `Type=notify` in the systemd service file then systemd should wait until the port is bound and you wouldn't need to sleep.
