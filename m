From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: do not know how to unpack source archive ...
Date: Sat, 11 Nov 2017 12:55:17 +0000
Message-ID: <31464.c343662841@nixpkgs.nixlore.dev>
In-Reply-To: <31464@nixpkgs.nixlore.dev>
References: <31464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31464#issuecomment-343662841
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchzip` is not a derivation, it is a function that returns a derivation. The basic `fetchrock` may look like this:
```nix
{ url, sha256 }: fetchurl {
  inherit url sha256;
  postFetch = ''your custom unpacker'';
}
```

I have not tried it, please tell if you need more assistance.
