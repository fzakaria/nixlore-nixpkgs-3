From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Python: split buildPythonPackage into two functions
Date: Wed, 31 Aug 2016 09:59:18 +0000
Message-ID: <18143.c243717267@nixpkgs.nixlore.dev>
In-Reply-To: <18143@nixpkgs.nixlore.dev>
References: <18143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18143#issuecomment-243717267
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh that's great (and will a good answer to a question I saw recently on the ml http://lists.science.uu.nl/pipermail/nix-dev/2016-August/021466.html).

I do not have a strong opinion about `mkPythonDerivation` vs `mkDerivation`. I am not sure how often someone will end-up with both `stdenv` and `python` “withed”. Seems to me that most cases will be like what you did when updating the first derivations:
- import lib instead of all stdenv
- use a `pythonPackage` set argument and build from its mkDerivation.

That said, I have no objection calling the function `mkPythonDerivation` to make sure there will never be ambiguities.

I will try have a closer look later on the whole PR later today.
