From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE print manager fails to build
Date: Wed, 13 Nov 2019 19:12:09 +0000
Message-ID: <73334.c553555121@nixpkgs.nixlore.dev>
In-Reply-To: <73334@nixpkgs.nixlore.dev>
References: <73334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73334#issuecomment-553555121
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears a cups update happened and they deprecated `httpReconnect` for `http2Reconnect`.
We should probably:
1. Report it on KDE's tracker.
They just need to use the different function in cups `http2Reconnect` that needs two other arguments.
2. Ignore it here with the proper flag
It's a warning being treated as an error. It should still work fine.
