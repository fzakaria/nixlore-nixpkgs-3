From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeconnect: [WIP/RFC] let dbus activate via systemd
Date: Mon, 17 Oct 2016 11:06:15 +0000
Message-ID: <19622.c254178194@nixpkgs.nixlore.dev>
In-Reply-To: <19622@nixpkgs.nixlore.dev>
References: <19622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19622#issuecomment-254178194
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to add, that in order to actually activate the configuration on nixos, you need the following:

``` nix
{
services.dbus.packages = with pkgs; [ kdeconnect ];
systemd.packages = with pkgs; [ kdeconnect ];
}
```
