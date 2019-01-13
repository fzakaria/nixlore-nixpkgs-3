From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: fix cross-compilation of extension modules
Date: Sun, 13 Jan 2019 18:57:07 +0000
Message-ID: <53320.c453855896@nixpkgs.nixlore.dev>
In-Reply-To: <53320@nixpkgs.nixlore.dev>
References: <53320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53320#issuecomment-453855896
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to keep `_sysconfigdata*.py` when cross-compiling because it's needed for extension modules. Probably best put it in a separate output so we don't have Python depending on `dev` outputs.

Using `export PYTHON_FOR_BUILD=${getBin pythonForBuild.interpreter}` seemed to break cross-compilation of Python itself.
