From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipenv fails to create python 2 environment
Date: Sun, 24 May 2020 07:02:15 +0000
Message-ID: <84568.c633189546@nixpkgs.nixlore.dev>
In-Reply-To: <84568@nixpkgs.nixlore.dev>
References: <84568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84568#issuecomment-633189546
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case you had not found it, the reason we need this is the following

https://github.com/NixOS/nixpkgs/blob/e4cd1ba5b8fc72dca67955f8ced74a17de397969/pkgs/development/interpreters/python/sitecustomize.py#L24-L39

Turns out that `virtualenv` creates a non-standard attribute, `sys.real_prefix`. We could consider that one in our `sitecustomize.py`.
https://stackoverflow.com/questions/1871549/determine-if-python-is-running-inside-virtualenv
