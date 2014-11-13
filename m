From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Relaxng error output from xmllint is useless
Date: Thu, 13 Nov 2014 20:02:13 +0000
Message-ID: <4966.c62956478@nixpkgs.nixlore.dev>
In-Reply-To: <4966@nixpkgs.nixlore.dev>
References: <4966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4966#issuecomment-62956478
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following change in `doc/default.nix` makes the debugging a bit better, but still painful:

```
    xmllint --xinclude manual.xml --output temp.xml
    xmllint --noout --nonet \
      --relaxng ${docbook5}/xml/rng/docbook/docbook.rng \
      temp.xml
```
