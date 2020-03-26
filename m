From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firejail: local profile handling fixed
Date: Thu, 26 Mar 2020 11:50:36 +0000
Message-ID: <77524.c604386257@nixpkgs.nixlore.dev>
In-Reply-To: <77524@nixpkgs.nixlore.dev>
References: <77524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77524#issuecomment-604386257
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to this fix, was configuration in `/etc/firejail` not being picked up? I'm not really sure with how firejail handles includes like these, but this actually broke local profile handling for me from 19.09 to nixos-unstable. I put my customization files in `~/.config/firejail` and that used to work, but now with includes hardcoded to `/etc/firejail`, they don't anymore and I have to move my configuration there instead.
