From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: automatically download virtualbox oracle extpack if allowUnfree = true
Date: Sat, 10 Feb 2018 15:54:28 +0000
Message-ID: <34796.c364664846@nixpkgs.nixlore.dev>
In-Reply-To: <34796@nixpkgs.nixlore.dev>
References: <34796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34796#issuecomment-364664846
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was already discussed previously in #672.

Personally, I'm more in favor of  the Gentoo way of solving this, require the user to explicitly ack the PUEL (via ACCEPT_LICENSE configuration in this case), and then just allowing it to build. As we don't build unfree packages on Hydra, this would still mean each user will download their own copy, and we don't redistributethe binaries.
