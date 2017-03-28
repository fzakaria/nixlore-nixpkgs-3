From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Initrd-SSH and Host Key generation
Date: Tue, 28 Mar 2017 18:08:14 +0000
Message-ID: <24399.c289855937@nixpkgs.nixlore.dev>
In-Reply-To: <24399@nixpkgs.nixlore.dev>
References: <24399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24399#issuecomment-289855937
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same host key would be a bad idea now because of no private Nix files -- to have the (private)key in initrd it needs to be in Nix store so it becomes globally accessible. Hence a warning in option's description; for now you'd be better with a different key.
