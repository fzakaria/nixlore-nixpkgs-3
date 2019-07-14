From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 19.03 dmenu / libX11 segfault regression
Date: Sun, 14 Jul 2019 14:38:40 +0000
Message-ID: <59625.c511208250@nixpkgs.nixlore.dev>
In-Reply-To: <59625@nixpkgs.nixlore.dev>
References: <59625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59625#issuecomment-511208250
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was a bug introduced in dmenu 4.9. It will be fixed in the next release. The workaround is to unset `XMODIFIERS` for dmenu. Meanwhile I ported the fix from upstream to `master` in 1f16d0496ce86d4c903e2e4ed6cbe4e952a7196f and `release-19.03` in 1f16d0496ce86d4c903e2e4ed6cbe4e952a7196f.
