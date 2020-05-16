From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: added otpgen callPackage in lexical order
Date: Sat, 16 May 2020 20:19:47 +0000
Message-ID: <87963.c629700850@nixpkgs.nixlore.dev>
In-Reply-To: <87963@nixpkgs.nixlore.dev>
References: <87963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87963#issuecomment-629700850
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you use `nix-env -i` without `-A` it will evaluate all packages and try to match their `name` attribute. So in your case, you would need `nix-env -i OTPGen`.

But it is better to use `-A` which will find it via attribute name listed in `all-packages.nix`:

```
nix-env -iA optgen
```

That will also be much faster.
