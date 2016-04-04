From: "Qusic" <Qusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ycmd fails to work with Atom you-complete-me plugin due to wrapper script
Date: Mon, 04 Apr 2016 14:31:03 +0000
Message-ID: <14349.c205322845@nixpkgs.nixlore.dev>
In-Reply-To: <14349@nixpkgs.nixlore.dev>
References: <14349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14349#issuecomment-205322845
X-GitHub-Login: Qusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not familiar with NixOS and here are my thoughts after reading the discussion above.
It is not appropriate to replace `__main__.py` with a bash script.
From python command line [documentation](https://docs.python.org/3/using/cmdline.html):

> When called with a directory name argument, it reads and executes an appropriately named script from that directory.

And atom-youcompleteme can't execute `__main__.py` directly without running `python` command because there is an option for user to choose which python executable to use(useful when multiple versions of python installed).
