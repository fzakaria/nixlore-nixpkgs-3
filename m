From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i686 swap problems in tests (master)
Date: Thu, 23 Feb 2017 16:46:03 +0000
Message-ID: <23107.c282048877@nixpkgs.nixlore.dev>
In-Reply-To: <23107@nixpkgs.nixlore.dev>
References: <23107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23107#issuecomment-282048877
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I was just stupid and haven't read the manual good enough:

```
# nix-build -A nixUnstable -o nix-new
# nix-build -A nix -o nix-old
# nixos-rebuild switch # to configuration with stable Nix
# nix-new/bin/nix-store --dump-db > db.nix
# mv /nix/var /nix/var.old
# systemctl restart nix-daemon.socket
# cat db.nix | nix-old/bin/nix-store --load-db
```

Not a nice procedure but better than a reinstall!
