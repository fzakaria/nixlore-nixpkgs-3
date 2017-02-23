From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i686 swap problems in tests (master)
Date: Thu, 23 Feb 2017 17:11:04 +0000
Message-ID: <23107.c282056430@nixpkgs.nixlore.dev>
In-Reply-To: <23107@nixpkgs.nixlore.dev>
References: <23107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23107#issuecomment-282056430
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A rough sketch of how could that work:

```
  systemd.services.nix-daemon.preStart = ''
    # Check that we can read the schema somehow
    if ! check-schema; then
      /nix/var/nix/current/bin/nix-store --dump-db > /nix/var/nix/db.dump
      mv /nix/var/nix/db /nix/var/nix/db.old
      if ! cat /nix/var/nix/db.dump | ${cfg.package}/bin/nix-store --load-db; then
        rm -rf /nix/var/nix/db
        mv /nix/var/nix/db.old /nix/var/nix/db
        echo "Failed to downgrade database schema" >&2
        exit 1
      fi
      rm /nix/var/nix/db.dump
      rm -rf /nix/var/nix/db.old
    fi
    ln -sf /nix/var/nix/current ${cfg.package}
  '';
```

There's still question of how to lock concurrent access...
