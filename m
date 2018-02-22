From: "palmeida" <palmeida@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /etc/os-release is an absolute symlink but should be a relative one for e.g. systemd-nspawn
Date: Thu, 22 Feb 2018 22:12:32 +0000
Message-ID: <28833.c367840213@nixpkgs.nixlore.dev>
In-Reply-To: <28833@nixpkgs.nixlore.dev>
References: <28833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28833#issuecomment-367840213
X-GitHub-Login: palmeida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@florianjacob I'm not on NixOS right now, but I can confirm `os-prober` works if `/etc/os-release` is a regular file. I have created it with the `environment.etc."os-release".mode` option in my `configuration.nix` and then tested with a probe that just checks for the existence of `/etc/os-release`, and the result of `os-prober` is:

`/dev/sda2:NixOS 17.09.3023.c882c4dd55e (Hummingbird):NixOS:linux`

I'll test the commit when I have time (not sure exactly when that will be...).
