From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dhcpcd service mysteriously starting after NixOS 19.03 -> 19.09 update
Date: Mon, 04 Nov 2019 17:51:01 +0000
Message-ID: <72416.c549470296@nixpkgs.nixlore.dev>
In-Reply-To: <72416@nixpkgs.nixlore.dev>
References: <72416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72416#issuecomment-549470296
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try downgrading to NixOS `19.09.840.8bf142e001b` and see if the problem still appears?

I suppose you can do it with
```console
# nixos-rebuild boot -I nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/8bf142e001b.tar.gz
```

My manually configured wired connection does not work since upgrading from NixOS `19.09.840` to `19.09.891` (#71655).
