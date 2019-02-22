From: "ptrhlm" <ptrhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.28 -> 6.0.6
Date: Fri, 22 Feb 2019 16:57:23 +0000
Message-ID: <53120.c466467248@nixpkgs.nixlore.dev>
In-Reply-To: <53120@nixpkgs.nixlore.dev>
References: <53120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53120#issuecomment-466467248
X-GitHub-Login: ptrhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So we should drop i686-linux from `meta`.

@flokli I removed "i686-linux" from `meta`. 
Maybe it is worth considering adding a separate package with VirtualBox version 5.2 for this platform.

> Have you tested adding USB 2/3 and other advanced hardware?

@bendlas Yes, I tried with USB2/3. 
I also looked at your nixos configuration.  You try to enable extension pack with `virtualbox.enableExtensionPack = true;` . It never worked for me this way, so I enabled it using virtualbox host module:

```nix
{
  virtualisation = {
    virtualbox.host = {
      enable = true;
      enableExtensionPack = true;
    };
  };
}
```

I also just realized that I disabled hardening in my configuration. I will try to rebuild and fix any problems.
