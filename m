From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: add sitecustomize.py, listen to NIX_PYTHONPATH and NIX_PYTHON_SCRIPT_NAME
Date: Tue, 23 May 2017 23:23:35 +0000
Message-ID: <25985.c303565347@nixpkgs.nixlore.dev>
In-Reply-To: <25985@nixpkgs.nixlore.dev>
References: <25985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25985#issuecomment-303565347
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I feel stupid: actually if Python script reimports itself then all paths and fixed `sys.argv[0]` are already in place since it's the same Python process! And if it restarts itself as a process hopefully it uses its `sys.argv[0]` for that. So we have all cases covered apart from rare ones when a script would try to rerun itself using `__file__` or something.
