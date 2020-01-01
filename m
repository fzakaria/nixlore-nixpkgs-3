From: "fourdragons" <fourdragons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nix-collect-garbage -d" should also cleanup boot entries
Date: Wed, 01 Jan 2020 19:20:23 +0000
Message-ID: <3542.c570076842@nixpkgs.nixlore.dev>
In-Reply-To: <3542@nixpkgs.nixlore.dev>
References: <3542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3542#issuecomment-570076842
X-GitHub-Login: fourdragons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sudo, so yes. After some further testing, including a completely fresh install, it seems to be that only manually-named (-p) entries are left after a garbage collection & rebuild.

So how does one delete manually-named entries?

Well, I found a way:
`sudo nix-store --delete --ignore-liveness /nix/store/<entry>`
`sudo rm /boot/loader/entries/<entry>`

Slight problem. While that works, it comes with a price. You'll never be able to do another rebuild.  DO NOT DO THAT!!!!
