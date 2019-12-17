From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[RFC]_mkDerivation:_support_version_suffix,_whi?= =?utf-8?q?ch_is_part_of_derivation_nam=E2=80=A6?=
Date: Tue, 17 Dec 2019 12:01:54 +0000
Message-ID: <75813.c566512549@nixpkgs.nixlore.dev>
In-Reply-To: <75813@nixpkgs.nixlore.dev>
References: <75813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75813#issuecomment-566512549
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak 
Version suffix is part of derivation name, which has special handling in `nix-env -u`. So if we update a package, but don't bump version (e.g. another Git revision), it should be reflected in `name`.

But I don't think this nuance should be reflected in Repology. Who even cares about explicit Git revision of a package in repology? That's why `meta.name` is cleaned up.

> The pre versions are not good

I just stick to what `nixUnstable` uses. Sure, we don't know what next version will be. The alternative is to use `2.3.1+` to relfect we are on explicit revision based upon `2.3.1` version. Would that be better?

> I don't like the YYYY.MM.DD syntax. ISO 8601 defines a standard that is commonly used. It can be recognized as a date and parsed by tools like repology. https://xkcd.com/1179/

This is also kinda stadard https://calver.org/ . If repology can recognize this as date, it is awesome, as this is exactly what we want (`2019.1.1`, `2019.01.01`, `2019-1-1` and `2019-01-01` should all be same version).

> Might be less confusing if they don't.

We have at least 1 case when `meta.name != name`, it is when we crosscompile. So I don't think it will hurt to have those different, especially as we publish `meta.name`.
