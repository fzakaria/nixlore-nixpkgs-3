From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grub: light grub by default, 150MB closure size reduction
Date: Thu, 02 Aug 2018 02:13:46 +0000
Message-ID: <42793.r142624613@nixpkgs.nixlore.dev>
In-Reply-To: <42793@nixpkgs.nixlore.dev>
References: <42793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42793#pullrequestreview-142624613
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I am not a fan of using special cased things like this. I know they exist in all-packages.nix , but IMO they shouldn't be there.

The issue with something like this is that it will break overlays settings grub2. Previously you could make an overlay with something like:

```
self: super: {
  grub2 = super.grub2.override {
    zfsSupport = true;
    xenSupport = false;
    efiSupport = true;
  };
}
```

If you think we should use the grub2 light by default, you should make ```grub2``` in all-packages.nix point to it. Doing it this way is just kind of confusing.
