From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add: XAPI (or Xenserver or XCP) + dependencies
Date: Sat, 14 Mar 2015 09:21:55 +0000
Message-ID: <5529.c80203399@nixpkgs.nixlore.dev>
In-Reply-To: <5529@nixpkgs.nixlore.dev>
References: <5529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5529#issuecomment-80203399
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@falsifian and @vbgl, thank you very much for reviewing the PR! I hope the changes can make it upstream soon.

Concerning the naming, I had problems figuring out the pattern that was used so far for package names, attributes and file names. It seems as a ocaml package is added without prefix in case it does not clash with any other package name, and prefixed with ocaml_ in case a package of the same name already existed in nixpkgs---or somehow like that, e.g. look at the ocaml module for cairo.
So I think it would be good to have a general naming scheme in place.

What I would suggest is the following for a package "bar":
bar -> name = bar, attribute = bar, directory = bar.
If "bar" is member of a package set "foo":
bar -> name = foo_bar, attribute = fooPackages.bar, directory = foo-packages/bar.

For example, for the cairo ocaml module that would be:
cairo -> name = ocaml_cairo, attribute = ocamlPackages.cairo, directory = ocaml-packages/cairo (or, to keep the changes small, directory = ocaml-modules/cairo).

I would reserve a character in the name of a package just for representing the hierarchical structure the package is in---maybe there is already a general character in use for that in nixpkgs. For example, I picked "_" for that, but it could be "@" or "/" or "." or any other character that is "reserved" for just that one purpose.

The xapi-storage vs. xapiStorage error probably slipped in when I removed the camelCase naming recently, thanks! Also, thanks for pointing me towards the ocaml-text URL issue.
