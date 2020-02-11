From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/iwd: add `networks` and `interfaces` option
Date: Tue, 11 Feb 2020 13:39:06 +0000
Message-ID: <75800.c584638269@nixpkgs.nixlore.dev>
In-Reply-To: <75800@nixpkgs.nixlore.dev>
References: <75800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75800#issuecomment-584638269
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed with @fpletz, we should ensure that `iwd` doesn't override SSID-configs managed by Nix. I added a patch which ensures that this doesn't happen if the file to update in `/var/lib/iwd` points to a store path.
