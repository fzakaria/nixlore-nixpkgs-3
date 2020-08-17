From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl88x2bu: init at 2020-03-05
Date: Mon, 17 Aug 2020 12:54:02 +0000
Message-ID: <82032.c674863637@nixpkgs.nixlore.dev>
In-Reply-To: <82032@nixpkgs.nixlore.dev>
References: <82032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82032#issuecomment-674863637
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-env -i rtl88x2bu` won't work, as that influences nothing over the system.

`boot.extraModulePackages = with config.boot.kernelPackages; [ rtl88x2bu ];` Should work, but perhaps could you give us more context @dps910? Also, to make sure your channels are updated, could you tell us if this command (run by root) works?

```
# nix search -u rtl88x2bu
```
