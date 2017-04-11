From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: TPM and debug shell
Date: Tue, 11 Apr 2017 10:05:08 +0000
Message-ID: <24499.c293211864@nixpkgs.nixlore.dev>
In-Reply-To: <24499@nixpkgs.nixlore.dev>
References: <24499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24499#issuecomment-293211864
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bashInteractive` will only be a dependency of `systemd.out`, not `systemd.lib`, which should be okay for most packages (I don't think there are many situations when one has `systemd.out` but not `bashInteractive` -- most likely he/she is on NixOS).

I don't have an opinion on TPM however -- it's indeed an untested feature. Maybe we can save ourselves one mass rebuild in the future when one puts some work to it, but maybe it breaks something...
