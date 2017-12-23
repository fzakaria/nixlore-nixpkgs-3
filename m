From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl: warn on GitHub/GitLab ref archives
Date: Sat, 23 Dec 2017 03:36:14 +0000
Message-ID: <32999.c353704634@nixpkgs.nixlore.dev>
In-Reply-To: <32999@nixpkgs.nixlore.dev>
References: <32999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32999#issuecomment-353704634
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `fetchurl` should warn on fetches of unstable archives

Correction: only if `postFetch` is empty. (Archive fetchers are implemented as `fetchurl { postFetch = ...; }`.

> I'm not sure whether it's better to place warning in the builder or use `lib.warn`

The latter is better because everyone will notice it during full eval, and it can be added and changed without a mass rebuild.

EDIT: oh, I forgot that this causes no rebuilds in any case.
EDIT2: no, changing fetchurl builder is a mass rebuild.
