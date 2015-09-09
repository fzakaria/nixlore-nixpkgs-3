From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox and VLC segfaults related to QT_PLUGIN_PATH
Date: Wed, 09 Sep 2015 01:07:27 +0000
Message-ID: <9732.c138743777@nixpkgs.nixlore.dev>
In-Reply-To: <9732@nixpkgs.nixlore.dev>
References: <9732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9732#issuecomment-138743777
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've hit the same issue with the recent update on unstable channel.

i've noted similar issues and a solution here:
https://nixos.org/wiki/Nix_impurities

# proposal

what you won't like: QT_PLUGIN_PATH is a global variable and as such problematic. **we could use make-wrapper to create a closure for each qt program.**
