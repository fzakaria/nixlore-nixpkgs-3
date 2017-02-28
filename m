From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stanchion: added test
Date: Tue, 28 Feb 2017 15:24:07 +0000
Message-ID: <23103.rc103477621@nixpkgs.nixlore.dev>
In-Reply-To: <23103.rc103073560@nixpkgs.nixlore.dev>
References: <23103@nixpkgs.nixlore.dev> <23103.rc103073560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23103#discussion_r103477621
X-GitHub-Login: mdaiter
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

Ah, sorry. Systemd does not work with Riak/Stanchion/Riak CS. @LnL7 and I attempted to solve this a few months back, but to no avail.
This is performed similarly to Riak's test.
