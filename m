From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system-config-printer: 1.5.11 -> 1.5.12
Date: Sat, 12 Oct 2019 18:26:52 +0000
Message-ID: <70931.c541350053@nixpkgs.nixlore.dev>
In-Reply-To: <70931@nixpkgs.nixlore.dev>
References: <70931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70931#issuecomment-541350053
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1.5.11-17

I wonder why fedora doesn't declare any dependence on `packagekit`.

> packagekit is a runtime dependency $out/bin/install-printerdriver.

So then I guess the `system-config-printer` nixos module/s needs to enable `services.packagekit.enable` then. And yes it does need it wrapped with the typelibs
* https://github.com/OpenPrinting/system-config-printer/blob/master/install-printerdriver.py#L5
