From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: wait for udev to settle before starting networkd
Date: Mon, 23 Apr 2018 07:19:16 +0000
Message-ID: <39340.c383478168@nixpkgs.nixlore.dev>
In-Reply-To: <39340@nixpkgs.nixlore.dev>
References: <39340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39340#issuecomment-383478168
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream systemd-networkd now renames network interfaces itself, which seems like a good idea, no?
That would prevent race conditions, but require us to have different udev rules, when networkd is enabled vs. disabled.
