From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add introspection files to the libpulseaudio package
Date: Sat, 29 May 2021 20:49:39 +0000
Message-ID: <73463.c850896784@nixpkgs.nixlore.dev>
In-Reply-To: <73463@nixpkgs.nixlore.dev>
References: <73463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73463#issuecomment-850896784
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at it again, the issue is that the vapi files (in `$out/share/vala/vapi`) are removed here:

https://github.com/NixOS/nixpkgs/blob/f188138af3ebfd2f4d3c87f591b23b98396424f9/pkgs/servers/pulseaudio/default.nix#L114

So you would either need to fix that in nixpkgs, or use the gigantic `pulseaudio` package instead.
