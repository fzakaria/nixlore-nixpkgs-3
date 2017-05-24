From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: add sitecustomize.py, listen to NIX_PYTHONPATH and NIX_PYTHON_SCRIPT_NAME
Date: Wed, 24 May 2017 06:48:43 +0000
Message-ID: <25985.c303633626@nixpkgs.nixlore.dev>
In-Reply-To: <25985@nixpkgs.nixlore.dev>
References: <25985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25985#issuecomment-303633626
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added two more commits
1. one where `wrapPythonPrograms` only wraps items in `$out/bin`. Sometimes we have scripts elsewhere, which might break due to this change. Then again, sometimes we have scripts that also work as modules. I'm not entirely sure about this change.
2. use the new `NIX_PYTHONPATH` in our builder

@abbradar when you say covered, do you mean our current implementation, or what we've been discussing here?
