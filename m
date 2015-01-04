From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS base images seem awfully big
Date: Sun, 04 Jan 2015 21:33:12 +0000
Message-ID: <5581.c68649992@nixpkgs.nixlore.dev>
In-Reply-To: <5581@nixpkgs.nixlore.dev>
References: <5581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5581#issuecomment-68649992
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! It looks like around 115M of that linux package is drivers. I was thinking that NixOS would boot to a minimal state (with almost no interesting drivers) and then `nixos-rebuild switch` itself to a reasonably usable state. Not sure how feasible/idealistic that is.

Given an assumed reachable binary cache, it seems like many of those other packages are not essential. Python, gcc, and so on could easily be omitted and retrieved separately when something needed them, right?
