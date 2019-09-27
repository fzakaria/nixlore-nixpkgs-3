From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macvim: Add sandboxProfile
Date: Fri, 27 Sep 2019 04:59:14 +0000
Message-ID: <69576.c535785851@nixpkgs.nixlore.dev>
In-Reply-To: <69576@nixpkgs.nixlore.dev>
References: <69576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69576#issuecomment-535785851
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated. It still allows full filesystem access because we don't know where Xcode is located, but we're now blocking `/usr/local`. I went ahead and allowed `fsctl` and `iokit-open` because it seems harmless relative to full filesystem access.
