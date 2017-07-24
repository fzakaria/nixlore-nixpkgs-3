From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable channel is severely outdated
Date: Mon, 24 Jul 2017 01:59:06 +0000
Message-ID: <27502.c317301107@nixpkgs.nixlore.dev>
In-Reply-To: <27502@nixpkgs.nixlore.dev>
References: <27502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27502#issuecomment-317301107
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jeremejevs When the channel is "stuck" I keep the system updated like this: in my local copy of nixpkgs I have a `current` branch pointing to the latest successful build. I cherry-pick the commits I want that haven't reached the channel yet: usually fixes, security patches, new packages... then I build the system with `nixos-rebuild switch -I nixpkgs=$HOME/src/nixpkgs`.
