From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wrapPythonProgram: use site.addsitedir instead of PYTHONPATH
Date: Tue, 16 Aug 2016 15:20:14 +0000
Message-ID: <17749.c240135927@nixpkgs.nixlore.dev>
In-Reply-To: <17749@nixpkgs.nixlore.dev>
References: <17749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17749#issuecomment-240135927
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also skip using `PYTHONPATH` and use [`PYTHONHOME`](https://docs.python.org/2/using/cmdline.html#envvar-PYTHONHOME) instead. `PYTHONHOME` would point to what `PYTHONPATH` currently points to, and then `PYTHONPATH` could be set at runtime to whatever.

``` bash
                 local -a wrap_args=("$f"
                                 --set PYTHONHOME ':' "$program_PYTHONPATH"
                                 --prefix PATH ':' "$program_PATH:$dir/bin")
```

I haven't tested this out yet but it seems perhaps promising?
