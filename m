From: "tiberiusf" <tiberiusf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go 1.11 fails with crypto/x509 and cgo
Date: Wed, 10 Apr 2019 15:26:30 +0000
Message-ID: <56348.c481738341@nixpkgs.nixlore.dev>
In-Reply-To: <56348@nixpkgs.nixlore.dev>
References: <56348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56348#issuecomment-481738341
X-GitHub-Login: tiberiusf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*Later edit*: By changing `$PATH` my coworker ended up using the `1.12` version installed through Brew instead of the `NixOS` version, so you can probably disregard what I wrote below.

---

Someone ran into this at work (also `1.11` on OS X)... this is what fixed it for him:
> Changing `$PATH` so that `/usr/local/bin/` comes before `$HOME/.nix-profile/bin`
