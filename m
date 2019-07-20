From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add/Update python packages
Date: Sat, 20 Jul 2019 00:14:20 +0000
Message-ID: <64962.rc305557934@nixpkgs.nixlore.dev>
In-Reply-To: <64962.rc305224672@nixpkgs.nixlore.dev>
References: <64962@nixpkgs.nixlore.dev> <64962.rc305224672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64962#discussion_r305557934
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy/default.nix b/pkgs/development/python-modules/sqlalchemy/default.nix
> @@ -6,32 +6,22 @@
> [...]
> -  ];
> -
>    checkInputs = [
>      pytest
>      mock
> -#     Disable pytest_xdist tests for now, because our version seems to be too new.
> -#     pytest_xdist
> +    pytest_xdist

It's not working. I tried different combinations and I can't get it to work without `pytest_xdist`.

Using `pytest` I get

```
ERROR: usage: pytest [options] [file_or_dir] [file_or_dir] [...]
pytest: error: unrecognized arguments: --max-worker-restart=5
  inifile: /build/SQLAlchemy-1.3.5/setup.cfg
  rootdir: /build/SQLAlchemy-1.3.5
```

Using `pytest test`, I get

```
ERROR: usage: pytest [options] [file_or_dir] [file_or_dir] [...]
pytest: error: unrecognized arguments: --max-worker-restart=5
  inifile: /build/SQLAlchemy-1.3.5/setup.cfg
  rootdir: /build/SQLAlchemy-1.3.5
```

I also tried `py.test` and `py.test test`, same error.

That's coming from [here](https://github.com/sqlalchemy/sqlalchemy/blob/190e0139e834e4271268652e058c280787ae69eb/setup.cfg#L8). Is this worth a patch or is there a way to fix it? I don't write Python, I'm not familiar with these tools.
