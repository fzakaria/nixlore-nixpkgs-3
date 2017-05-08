From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GlusterFS python tools all have import errors
Date: Mon, 08 May 2017 19:54:06 +0000
Message-ID: <25620.c299972669@nixpkgs.nixlore.dev>
In-Reply-To: <25620@nixpkgs.nixlore.dev>
References: <25620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25620#issuecomment-299972669
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 `buildPythonpackage` and `buildPythonApplication` are for building Python packages, typically `setuptools` packages. They build from source/sdist a wheel which is then installed.

They use the shell function `wrapPythonPrograms` that patches Python scripts to set their name (which is incorrect when Python scripts are wrapped because Python doesn't respect `exec -a`) and hardcodes their Python dependencies (using `site`) . The `wrapPythonPrograms` function is defined in the `wrapPython` package. 

In this case you only have scripts that need a Python interpreter that can find the modules provided by this package. Then its most straightforward, and least error prone, to use `wrapProgram`. We use `set PYTHONPATH` instead of `--prefix PYTHONPATH` because otherwise programs may break because of a leaking `PYTHONPATH`.
