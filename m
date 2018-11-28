From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnist: init at 2018-11-16
Date: Wed, 28 Nov 2018 09:54:00 +0000
Message-ID: <50448.c442386996@nixpkgs.nixlore.dev>
In-Reply-To: <50448@nixpkgs.nixlore.dev>
References: <50448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50448#issuecomment-442386996
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's preferable to `ln` over `cp` since `fetchurl` is going to install the sources in the nix store.

The only other approach I can think of would be to use `fetchzip` instead of fetchurl and `install -D -t $out <theFlatFilesWeWant>` in your install phase?
You may need to add `unpackPhase` to you list of phases for this to work. I have not tested locally.
`migmix` font seems to be close enough to what I have in mind.
