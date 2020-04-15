From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] [RFC] Declarative wrappers
Date: Wed, 15 Apr 2020 18:41:09 +0000
Message-ID: <85103.c614210933@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103#issuecomment-614210933
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, in many cases the generic builders need to be modified, not the packages that use them.

Correct. I hoped someone will notice that. I just didn't want to trigger a rebuild for the whole `python3.pkgs` set. This is true for the QT modules as well.

> Haven't looked at it in detail but PYTHONPATH should be avoided.

I suppose you suggest we should use `NIX_PYTHONPATH`? It should be fairly easy to switch to it. I just never really got to the bottom of this ever since I started exploring Nixpkgs' Python wrapping system...
