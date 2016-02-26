From: "fkz" <fkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network-manager: declarative config
Date: Fri, 26 Feb 2016 13:24:39 +0000
Message-ID: <12219.c189271203@nixpkgs.nixlore.dev>
In-Reply-To: <12219@nixpkgs.nixlore.dev>
References: <12219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12219#issuecomment-189271203
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus I've also tried this out in #12307 and it seems to work. Unfortunately I currently don't have much time to work on it.
Still, I think that's kind of a sense of false security, since the PSK really is the 'secret' which would still be world-readable in the nix store. I don't see much advantage to just storing the password. 
The only way to avoid that would be using the encrypt primopp (edolstra/nix@6b70036) but that's currently not in nix master.
