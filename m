From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stanchion: added test
Date: Sat, 25 Feb 2017 07:25:44 +0000
Message-ID: <23103.rc103073560@nixpkgs.nixlore.dev>
In-Reply-To: <23103.patch.63716736581a@nixpkgs.nixlore.dev>
References: <23103@nixpkgs.nixlore.dev> <23103.patch.63716736581a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23103#discussion_r103073560
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/stanchion.nix b/nixos/tests/stanchion.nix
> @@ -0,0 +1,29 @@
> [...]
> +      };
> +  };
> +
> +  testScript = ''
> +    startAll;
> +
> +    $master->waitForUnit("riak");
> +    $master->sleep(20); # Hopefully this is long enough!!

What are you waiting for here? Shouldn't this rather be fixed in the systemd service?
