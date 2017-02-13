From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] test all postgresql versions, test server restart (#1735)
Date: Mon, 13 Feb 2017 22:02:40 +0000
Message-ID: <22655.rc100909994@nixpkgs.nixlore.dev>
In-Reply-To: <22655.patch.ab22a0803996@nixpkgs.nixlore.dev>
References: <22655@nixpkgs.nixlore.dev> <22655.patch.ab22a0803996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22655#discussion_r100909994
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql.nix b/nixos/tests/postgresql.nix
> @@ -1,26 +1,44 @@
> [...]
> -  testScript = ''
> -    startAll;
> -    $master->waitForUnit("postgresql");
> -    $master->sleep(10); # Hopefully this is long enough!!
> -    $master->succeed("echo 'select 1' | sudo -u postgres psql");
> -  '';
> +  testScript = builtins.concatStringsSep "\n" (map (p: ''
> +    ${"$"}${p}->start;

Can't you write this more simply as:

```
$${p}->start;
```

? See the [Strings section](http://nixos.org/nix/manual/#idm140737318143472) in the Nix manual.
