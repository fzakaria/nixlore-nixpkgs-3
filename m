From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin: Unable to connect, does not connect to Tor network
Date: Tue, 15 Oct 2019 17:02:40 +0000
Message-ID: <71005.c542310998@nixpkgs.nixlore.dev>
In-Reply-To: <71005@nixpkgs.nixlore.dev>
References: <71005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71005#issuecomment-542310998
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to re-open this issue. I am reliably able to reproduce this issue by

1. start with a fresh state directory: `rm ~/.local/share/tor-browser/TorBrowser -rf`
1. start `tor-browser`, connect to tor, load a website, close the window
1. start `tor-browser` again, load a website, close the window
1. start `tor-browser` again, load a website. Now the issue described above appears.

So for me tor isn't started anymore the third time I launch tor-browser.
