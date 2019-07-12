From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: add sitecustomize.py, listen to NIX_PYTHONPATH
Date: Fri, 12 Jul 2019 11:05:01 +0000
Message-ID: <64634.r261195857@nixpkgs.nixlore.dev>
In-Reply-To: <64634@nixpkgs.nixlore.dev>
References: <64634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64634#pullrequestreview-261195857
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Additionally, this commit introduces `NIX_PYTHON_SCRIPT_NAME` which
can be used for setting `sys.argv[0]`.

Not in the commit, a rebasing mistake?

I needed to read on the previous discussions since I have completely forgotten what's the problem we are trying to solve :D

It's better than using `PYTHONHOME`. I like the idea of unsetting the variable; if we apply it to `NIX_PYTHON_SCRIPT_NAME` won't this solve its leakiness? I don't see any other problems with it, maybe I missed anything in https://github.com/NixOS/nixpkgs/pull/25985?

We still don't solve crazy cases like (5) from https://github.com/NixOS/nixpkgs/pull/25985#issuecomment-303728027 but that's a clear improvement.

Reviewed-by: abbradar <abbradar@users.noreply.github.com>
