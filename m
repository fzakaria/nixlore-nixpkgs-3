From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't download cache info from cache.nixos.org
Date: Mon, 08 Feb 2016 12:07:12 +0000
Message-ID: <5349.c181338154@nixpkgs.nixlore.dev>
In-Reply-To: <5349@nixpkgs.nixlore.dev>
References: <5349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5349#issuecomment-181338154
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a massive ball-ache and nearly had me stumped.

Installed through the binary tarball method on debian. Debian doesn't have a "bundled" pem file, instead a collection of individual files, so doesn't work by default.

Note that if you're using a multi-user nix install, you've got to make sure this `CURL_CA_BUNDLE` env var is applied to `nix-daemon` wherever it is running (I just added an `Environment=...` line to my systemd service file).
