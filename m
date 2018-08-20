From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling ntp sync conflict with nixos-rebuild build-vm #2362
Date: Mon, 20 Aug 2018 06:47:19 +0000
Message-ID: <45368.c414213849@nixpkgs.nixlore.dev>
In-Reply-To: <45368@nixpkgs.nixlore.dev>
References: <45368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45368#issuecomment-414213849
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use ```lib.mkForce```:

```
services.timesyncd.enable = lib.mkForce true;
```
