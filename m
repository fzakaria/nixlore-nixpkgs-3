From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: add module
Date: Tue, 03 Jan 2017 23:27:11 +0000
Message-ID: <17933.c270254997@nixpkgs.nixlore.dev>
In-Reply-To: <17933@nixpkgs.nixlore.dev>
References: <17933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17933#issuecomment-270254997
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One important comment from @zx2c4 that wasn't addressed is the fact that `wireguard.conf` is stored in the world readable /nix/store. Although I'm guilty myself of storing secrets in the /nix/store (because it's so damn convenient as a deployment mechanism) we shouldn't force users to do something dangerous. It should always be there choice.

@zx2c4 one simple feature that could really help us is if you can store the private key in a file and reference it with `PrivateKeyFile`. This is just like SSH referencing the file storing the private key with `IdentityFile`. For convenience and consistency it would be good to also have `PresharedKeyFile` and `PublicKeyFile`.

Ideally `PrivateKey` is deprecated in favour of `PrivateKeyFile` and a check is added that makes sure the private key file isn't world readable.

Finally I would like to say that I'm excited that WireGuard is being integrated into NixOS. My colleague @FPtje and I are currently setting up a StrongSwan VPN and it's difficult and error prone. I'm looking forward switching over to WireGuard once it's in the next NixOS release. Thanks to anybody involved in this PR!
