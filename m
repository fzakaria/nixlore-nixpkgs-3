From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3: add `configFile` to enable cutom configuration locations
Date: Sun, 02 Jul 2017 12:38:02 +0000
Message-ID: <26983.c312489441@nixpkgs.nixlore.dev>
In-Reply-To: <26983@nixpkgs.nixlore.dev>
References: <26983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26983#issuecomment-312489441
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW this was unneeded:

```
  services = {
    xserver = {
      windowManager.i3 = {
        enable = true;
        configFile = ./i3.config;
      };
```

IMO we should revert this change to avoid duplicate / confusing configuration changes

Note, searching for `i3` in the options shows this: https://nixos.org/nixos/options.html#i3
