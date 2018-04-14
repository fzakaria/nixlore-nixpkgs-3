From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Switch to Nix 2.0
Date: Sat, 14 Apr 2018 17:00:04 +0000
Message-ID: <34636.c381343588@nixpkgs.nixlore.dev>
In-Reply-To: <34636@nixpkgs.nixlore.dev>
References: <34636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34636#issuecomment-381343588
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think these changes caused https://github.com/NixOS/nixpkgs/issues/38477. Previously, a `mount --rbind /sys` was done, but no longer, so I bet `efivarfs` is not getting mounted inside the `nixos-enter` chroot anymore.
