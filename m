From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nixos] Login prompt appears over the status text while loading
Date: Mon, 14 Oct 2013 15:05:51 +0000
Message-ID: <1074.c26261651@nixpkgs.nixlore.dev>
In-Reply-To: <1074@nixpkgs.nixlore.dev>
References: <1074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1074#issuecomment-26261651
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy The following works:

```
    systemd.units."getty@tty1.service".text =
      ''
        .include /etc/systemd/system/getty@.service
        [Unit]
        After=multi-user.target
      '';
```

However, it does cause systemd to warn about a cyclic dependency (since getty.target is ordered _before_ multi-user.target).
