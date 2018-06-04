From: "cumber" <cumber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: taffybar-1.0.2: gcc command line is too long because of repeated flags
Date: Mon, 04 Jun 2018 01:05:11 +0000
Message-ID: <40013.c394208830@nixpkgs.nixlore.dev>
In-Reply-To: <40013@nixpkgs.nixlore.dev>
References: <40013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40013#issuecomment-394208830
X-GitHub-Login: cumber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried setting `strictDeps = true` on taffybar using an overlay, looking like this:

```nix
self: super: {
  haskellPackages = super.haskellPackages.extend (hpSelf: hpSuper:
    {
    taffybar = hpSuper.taffybar.overrideDerivation (drv: { strictDeps = true; });
```

(also with a fix for gi-dbusmenugtk3 in there)

But I still get the same argument list too long error. (This is now taffybar-2.1, not 1.0.2 as in the original report)
