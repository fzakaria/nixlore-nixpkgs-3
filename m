From: "amazari" <amazari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fromXML builtin?
Date: Sun, 10 Mar 2019 11:36:47 +0000
Message-ID: <57239.c471280027@nixpkgs.nixlore.dev>
In-Reply-To: <57239@nixpkgs.nixlore.dev>
References: <57239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57239#issuecomment-471280027
X-GitHub-Login: amazari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Thanks your answers.

> Yes, I suppose the best way _for now_ is to use some generic xml2json with `builtins.fromJSON`.

Excuse my lake of experience with nix, but is it possible to use an executable (ie. xml2json) from a derivation within some nix code? I mean, ideally I would like the list of available addons to be dynamic and not generated beforehand like
```
myKodi = kodi.withAddonsFrom "http://url-to-repo1" [
                       definitelyLegalContentAddon1,
                       starTrekLeetTheme
                    ]
                   .withAddonsFrom "http://url-to-repo2" [
                       ...
                       ...
                    ];
```
Here the list of available addons would be dynamically generated at runtime. Is something like that feasible ? Desirable? 

> BTW, nix builtin issues actually belong into a [different repo](https://github.com/NixOS/nix), but here it's not 100% clear (to me) whether the builtin approach will turn out to be the best one.

Indeed, this could be a pure nix implementation in the lib. Using builtin might make the implementation easier and sturdier by using a mature native parsing library, I guess.

Thanks!
