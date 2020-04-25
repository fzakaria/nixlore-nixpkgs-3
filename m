From: "mat8913" <mat8913@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak SSL Certificate problem
Date: Sat, 25 Apr 2020 09:29:20 +0000
Message-ID: <82422.c619350243@nixpkgs.nixlore.dev>
In-Reply-To: <82422@nixpkgs.nixlore.dev>
References: <82422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82422#issuecomment-619350243
X-GitHub-Login: mat8913
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem is caused by https://github.com/NixOS/nixpkgs/blob/fcf547d0e23b4be19fdd877a1e31dff0d0b0498d/pkgs/development/libraries/p11-kit/default.nix#L29.

Changing it to `"--with-trust-paths=/etc/ssl/certs/ca-certificates.crt"` works for me. Alternatively, you can just disable flatpak's p11 server by reverting 02213fdff268d2296e7e495954e8decaa8b2825e.
