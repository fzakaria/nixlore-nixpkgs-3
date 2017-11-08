From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: All bzip2 src URLs are 404
Date: Wed, 08 Nov 2017 15:36:24 +0000
Message-ID: <31396.c342855066@nixpkgs.nixlore.dev>
In-Reply-To: <31396@nixpkgs.nixlore.dev>
References: <31396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31396#issuecomment-342855066
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Override without rebuild:

```
  bzip2 = super.bzip2.overrideAttrs (oldAttrs: {
    src = fetchurl {
      url = "http://ftp.suse.com/pub/people/sbrabec/bzip2/old/tarballs/${oldAttrs.name}.tar.gz";
      sha256 = "0b5b5p8c7bslc6fslcr1nj9136412v3qcvbg6yxi9argq9g72v8c";
    };
  });
```
