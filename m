From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gap: 4r8p3 -> 4r8p10
Date: Wed, 11 Apr 2018 11:57:44 +0000
Message-ID: <38754.c380426227@nixpkgs.nixlore.dev>
In-Reply-To: <38754@nixpkgs.nixlore.dev>
References: <38754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38754#issuecomment-380426227
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, sage needs one patch more (one that disables loading any packages by default) so that `gap` and `libgap` work together (`libgap` needs to be installed *in addition to* `gap`).

But that other patch is not universally useful (might be harmful) which is why I didn't include it here. I added a `gap-libgap-compatible` to `all-packages.nix`, which fixes the version on `4r8p6` and adds that patch. I'll upstream that together with the libgap package.
