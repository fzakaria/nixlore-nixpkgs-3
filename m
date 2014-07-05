From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Load ehci_hcd before ohci_hcd and uhci_hcd
Date: Sat, 05 Jul 2014 06:56:58 +0000
Message-ID: <3180.c48079920@nixpkgs.nixlore.dev>
In-Reply-To: <3180@nixpkgs.nixlore.dev>
References: <3180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3180#issuecomment-48079920
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test it without switching to unstable. `nixos-version` prints after the version the hash of the commit you are on. Just checkout this commit and apply your changes. Something like this should do the checkout automatically (That's what I use regular):

```
git checkout $(nixos-version | awk -F' ' '{print $1}' | rev | cut -c1-7 | rev)
```
