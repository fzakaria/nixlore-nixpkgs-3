From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/manual: print context on failing xmllint validation
Date: Tue, 21 Nov 2017 12:50:11 +0000
Message-ID: <31806.c346017031@nixpkgs.nixlore.dev>
In-Reply-To: <31806@nixpkgs.nixlore.dev>
References: <31806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31806#issuecomment-346017031
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I love the output, I don't love that we have to do it ourselves.
Sure; on the other hand they use a pretty standard format for error messages (`file:linenumber`).

> Can you think of an easy way to apply this to the nixpkgs docs too?

Should be possible, but we already use `jing` for that it seems?
```
    xmllint --nonet --xinclude --noxincludenode manual.xml --output manual-full.xml
    ${pkgs.jing}/bin/jing ${pkgs.docbook5}/xml/rng/docbook/docbook.rng manual-full.xml
```
afaik that gives better output. See https://github.com/NixOS/nixpkgs/pull/14320
