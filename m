From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Python: use separate output for tkinter
Date: Wed, 12 Oct 2016 06:44:12 +0000
Message-ID: <19309.c253132561@nixpkgs.nixlore.dev>
In-Reply-To: <19309@nixpkgs.nixlore.dev>
References: <19309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19309#issuecomment-253132561
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks the scripts in scribus again (see #19292).

Correct, as long as we split Python we will break some things, but with `tkinter` its only very few packages that are affected. The fix will be `pythonEnv = python.withPackages(ps:[ps.python.tkinter])`.

(Note that this will work because we dropped the `pythonPath` requirement in `python.buildEnv`.)
