From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calibre expression got broken recently
Date: Wed, 31 Jul 2019 18:51:37 +0000
Message-ID: <65313.c516975352@nixpkgs.nixlore.dev>
In-Reply-To: <65313@nixpkgs.nixlore.dev>
References: <65313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65313#issuecomment-516975352
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this was closed on accident due to the "..., partially fixes #65313" message.

There is a typo in --prefix that the colon is attached to PYTHONPATH and PATH. Additionally the qtWrapperArgs are not shell-evaluated in wrapQtApp, so that could be fixed by moving the python --prefix to the wrapping in the installPhase directly like so: `wrapQtApp $program --prefix PYTHONPATH : $PYTHONPATH`
After that the original / other partial problem returns, and I think @FRidh is fixing that in #56354
