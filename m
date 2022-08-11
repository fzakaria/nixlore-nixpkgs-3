From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plymouth does not show password prompt with encrypted root
Date: Thu, 11 Aug 2022 02:12:19 +0000
Message-ID: <26722.c1211483762@nixpkgs.nixlore.dev>
In-Reply-To: <26722@nixpkgs.nixlore.dev>
References: <26722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26722#issuecomment-1211483762
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an encrypted ZFS root. With this config

```nix
{
  boot.plymouth.enable = true;
  boot.initrd.systemd.enable = true;
}
```

I get a textual prompt for the password. But if I include the changes from https://github.com/NixOS/nixpkgs/pull/179619, I get a graphical prompt, even with the default `bgrt` theme.

It sure does take a long time for udev initialization to finish and for Plymouth to take over, though.
