From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: add sitecustomize.py, listen to NIX_PYTHONPATH and NIX_PYTHON_SCRIPT_NAME
Date: Sun, 28 May 2017 09:14:15 +0000
Message-ID: <25985.c304502354@nixpkgs.nixlore.dev>
In-Reply-To: <25985@nixpkgs.nixlore.dev>
References: <25985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25985#issuecomment-304502354
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a new idea on how can we make this work: what if we used custom Python wrappers? Like this:

1. For a given derivation, we compute full `NIX_PYTHONPATH` like in your latest patchset;
2. We then do `makeWrapper ${python}/bin/python $out/python-wrapper --set NIX_PYTHONPATH $NIX_PYTHONPATH`;
3. We patch all Python scripts' shebangs to point to this interpreter.

Advantages:
* Covers cases when you run scripts directly and when you import them;
* No patching;

Disadvantages:
* Doesn't cover a new case that I mentioned before -- when someone runs scripts by passing them to Python, like [in Meson case](https://github.com/NixOS/nixpkgs/commit/0ee8160aa457507c89b1f42a763d3c16c9373970).

Not sure how this could be fixed so it seems we are at least partially stuck with sed patching...Any idea on how to improve upon this?
