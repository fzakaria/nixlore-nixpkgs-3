From: "NotaseCretagen" <NotaseCretagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Manual: misleading description for '' multi-line quotes
Date: Fri, 29 Apr 2016 10:00:08 +0000
Message-ID: <15076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15076
X-GitHub-Login: NotaseCretagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: **tl;dr:** https://github.com/NixOS/nixpkgs/issues/15076#issuecomment-215827389
## Issue description

The manual [here](https://nixos.org/releases/nixos/unstable/nixos-16.09pre79453.32b7b00/manual/index.html#sec-configuration-file) (or source code [here](https://github.com/NixOS/nixpkgs/blob/7475728593a49f09c4b7b959b15513aee38ab4b4/nixos/doc/manual/configuration/config-file.xml#L109-L113))says:
`The main difference is that preceding whitespace is automatically stripped from each line, and that characters like " and \ are not special (making it more convenient for including things like shell code).`

while talking about `''` quotes.
But that's misleading, because it actually strips preceding whitespace intelligently with indentation in mind, as [this](https://github.com/NixOS/nixpkgs/blob/39ebb01d6e8d19b042fe65d303234d0db27877eb/doc/stdenv.xml#L79-L82) says:
``` xml
(Note the use of <literal>''</literal>-style string literals, which
are very convenient for large multi-line script fragments because they
don’t need escaping of <literal>"</literal> and <literal>\</literal>,
and because indentation is intelligently removed.)</para>
```
ie. this remains unchanged
``` nix
{
  a = ''
    line1
#   line2
    line3'';
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15076
