From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vlc install builds strange dependencies
Date: Mon, 12 Nov 2018 14:38:57 +0000
Message-ID: <50253.c437904650@nixpkgs.nixlore.dev>
In-Reply-To: <50253@nixpkgs.nixlore.dev>
References: <50253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50253#issuecomment-437904650
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like it's caused by some odd use of nixos with replace-dependency in an overlay, meaning that nixos needs to be built before evaluation can complete.

Does `nix-env -f '<nixpkgs>' -iA vlc --arg overlays [] --arg config {}` work as expected?
