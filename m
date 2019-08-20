From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [WIP] Add canon lasor printer driver. (CAPT Printer Driver for Linux)
Date: Tue, 20 Aug 2019 08:49:43 +0000
Message-ID: <65069.c522919426@nixpkgs.nixlore.dev>
In-Reply-To: <65069@nixpkgs.nixlore.dev>
References: <65069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65069#issuecomment-522919426
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> beside `ccp://` protocol problem there also missing `ccpdadmin` command

ccpdadmin is present, but not in the system path. To add it to the system path, you can add in `canon-cups-capt-config.nix` (from memory, expect typos).
```
    environment.systemPackages = [ canon-cups-capt ];
```

or you can extract the full path to `ccpd` from `systemctl cat ccpd` and replace `ccpd` by `ccpdadmin` in that path.
