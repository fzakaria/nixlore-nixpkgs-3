From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.pullImage SHA256 mismatch
Date: Thu, 01 Mar 2018 10:53:41 +0000
Message-ID: <36151.c369554768@nixpkgs.nixlore.dev>
In-Reply-To: <36151@nixpkgs.nixlore.dev>
References: <36151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36151#issuecomment-369554768
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo As far as I understand, the fixed output derviations should use the provided `sha256` in the `mkDerivation` call to check it against the result of the hash of `$out` after the builder ran.

What I found puzzling is that:
```
sha256 = 7539c28c4dbfc55addf5c3f439d26b964c4b04cd780a066c708242867356eb0b
expected = 02zbarrqchl2f1n0c2kqrl24nk4ndg93kx63ypfmmidz9n6c4fbm
actual = 0krb538sxyq9wr12glkm9z0w3pbiplx4g5hx9h5z9h3pmi6qqq89
```
-----------

thinking pause

-----------

Oh wait I think I understand, the `sha256` as in the `default.nix` is actually written in hexadecimal (base16) but `nix` converts it to base32 for the output.  That explains it :+1: 

I was completely puzzled why it said expected hash `02zbarrqchl2f1n0c2kqrl24nk4ndg93kx63ypfmmidz9n6c4fbm` instead of `7539c28c4dbfc55addf5c3f439d26b964c4b04cd780a066c708242867356eb0b`
