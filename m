From: "alexandergall" <alexandergall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cloud-init: 0.7.6 -> 0.7.9 + module improvements
Date: Fri, 21 Apr 2017 09:23:47 +0000
Message-ID: <23024.c296140585@nixpkgs.nixlore.dev>
In-Reply-To: <23024@nixpkgs.nixlore.dev>
References: <23024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23024#issuecomment-296140585
X-GitHub-Login: alexandergall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that `/etc/` is mounted read-only since 17.03, that's why the standard `set_hostname` module no longer works. I guess this needs to be fixed in the `nixos` `cloud-init` distro.

Also, resizing of the root disk doesn't work because `growpart` is missing. Can you please add it to `pkgs`? Here is how I build it in my cloud-image code: https://github.com/alexandergall/nixos-cloud-image/blob/master/nixos/modules/services/system/cloud-init.nix
