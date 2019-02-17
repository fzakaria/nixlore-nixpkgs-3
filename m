From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: allow dependencies for python scripts
Date: Sun, 17 Feb 2019 18:12:51 +0000
Message-ID: <55933.c464489749@nixpkgs.nixlore.dev>
In-Reply-To: <55933@nixpkgs.nixlore.dev>
References: <55933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55933#issuecomment-464489749
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for looking into this. The problem is a bit more general than just the python case here. For example we have the same issue but with perl in #35537. I think the correct solution should be using the `buildPythonApplication` because it implements various quirks of python packaging and we don't want to reimplement that in texlive. I think the simplest solution here would be to just drop pygmentex from texlive and then `pygmentex` will be provided in the only one way via your original expression.
