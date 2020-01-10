From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] firefox-esr-52: remove, it's EOL around now
Date: Fri, 10 Jan 2020 17:02:41 +0000
Message-ID: <45787.c573119589@nixpkgs.nixlore.dev>
In-Reply-To: <45787@nixpkgs.nixlore.dev>
References: <45787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45787#issuecomment-573119589
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We really shouldn't keep around old and insecure versions of packages, especially in sensitive applications like the Tor Browser.

Things using insecure versions of firefox should be marked as insecure, if not moved into an overlay.

If I'm not mistaken, this currently includes all `firefoxPackages.tor-browser*`, and `tor-browser-bundle` (as it uses `firefoxPackages.tor-browser`).

`tor-browser-bundle-bin` seems to be fine, it uses a tarball from `dist.torproject.org`, and if we don't trust the binary + checksum from there, we have much more serious problems.
