From: "caugner" <caugner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: add imagick + mailparse support
Date: Fri, 22 Jun 2018 11:40:21 +0000
Message-ID: <42363.c399414040@nixpkgs.nixlore.dev>
In-Reply-To: <42363@nixpkgs.nixlore.dev>
References: <42363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42363#issuecomment-399414040
X-GitHub-Login: caugner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, since `nix-shell -p nox --run "nox-review wip"` is still running (for over an hour now), I tried to recreate this in my `/etc/nixos/configuration.nix`:

```nix
# ...

nixpkgs.config.packageOverrides = pkgs: {
  phpCustom = (pkgs.php.merge ({
    name = "php-custom";
    configurateFlags = ["--enable-imagick" "--enable-mailparse"];
  }));

# ...
}
```

Unfortunately, this did not yield the expected result, i.e. `php -m` still doesn't list `imagick` and `mailparse` as PHP extensions. I suppose I have to add those to the `php.ini` somehow, but I'm not quite sure yet how that works.

**Update**:

This did the trick:

```nix
# ...

environment.etc."php.d/custom.ini".text = ''
  extension = ${pkgs.phpPackages.imagick}/lib/php/extensions/imagick.so
  extension = ${pkgs.phpPackages.mailparse}/lib/php/extensions/mailparse.so
'';

# ...
```

So I think this can be considered tested now.
