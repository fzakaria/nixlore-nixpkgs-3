From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tinc module fails if private key missing
Date: Tue, 10 Feb 2015 16:29:02 +0000
Message-ID: <6195.c73731109@nixpkgs.nixlore.dev>
In-Reply-To: <6195@nixpkgs.nixlore.dev>
References: <6195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6195#issuecomment-73731109
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, that successfully creates the `ed25519_key.priv` file, but it does so even if I already have an `rsa_key.priv` file. Tinc seems to work besides that.

Note: I do see this new error (or warning?) in my system log:

```
Feb 10 08:19:36 angel-nixos tinc.falsifian-start[1601]: Parsing Ed25519 public key file `/etc/tinc/falsifian/hosts/sylph' failed.
```

That file only has an RSA key, not an ED25519 key... so I guess all I'm saying is annoying messages appear when you go ahead and create the `ed25519_key.priv` after I already have a working RSA configuration.
