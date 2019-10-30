From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add fqdn to /etc/hosts
Date: Wed, 30 Oct 2019 13:56:00 +0000
Message-ID: <72077.c547915781@nixpkgs.nixlore.dev>
In-Reply-To: <72077@nixpkgs.nixlore.dev>
References: <72077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72077#issuecomment-547915781
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I also had a fqdn in `/etc/hostname`, which required me to set the `services.avahi.hostName` to the non-fqdn'-ed variant to get it to work.

Reading a bit on the internet, this is probably a bad idea. Can we raise a warning if `networking.hostName` contains a dot, and maybe still have the code here handle it gracefully?
