From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: we package waf, no reason to inline it
Date: Mon, 10 Apr 2017 09:01:22 +0000
Message-ID: <24790.c292890603@nixpkgs.nixlore.dev>
In-Reply-To: <24790@nixpkgs.nixlore.dev>
References: <24790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24790#issuecomment-292890603
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mpv will try to download waf and then run it, which obviously doesn't work for us. The workaround introduced was to have nix pull it down instead, but as it is already available in nixpkgs, we might as well just use that.
