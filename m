From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make python interpreters manylinux aware
Date: Mon, 16 Dec 2019 14:47:39 +0000
Message-ID: <75757.c566092221@nixpkgs.nixlore.dev>
In-Reply-To: <75757@nixpkgs.nixlore.dev>
References: <75757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75757#issuecomment-566092221
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In our experience that isn't actually true. What will happen is that autoPatchElfHook is going to fail and your entire build will fail.

If you use it in a nix-build, yes. I was talking about impurely using wheels.

So, I propose we:
- remove `_manylinux.py`
- have separate derivations for each spec that *propagate* the libs and `autoPatchelfHook`. These can be `manylinux1`, `manylinux2010` and `manylinux2014`. The lists could then be put in a let...in.

Is there anything that is not considered?
