From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nbstripout: init at 0.3.0
Date: Mon, 08 May 2017 08:32:53 +0000
Message-ID: <25609.c299806124@nixpkgs.nixlore.dev>
In-Reply-To: <25609@nixpkgs.nixlore.dev>
References: <25609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25609#issuecomment-299806124
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used `substituteInPlace` in a few places.

Also, I removed `pytest-runner` from `setup_requires`. However, now I get a new error for `nbstripout`:

```
Copying nbstripout.egg-info to build/bdist.linux-x86_64/wheel/nbstripout-0.3.0-py2.7.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/nbstripout-0.3.0.dist-info/WHEEL
installing
/tmp/nix-build-python2.7-nbstripout-0.3.0.drv-0/nbstripout-0.3.0/dist /tmp/nix-build-python2.7-nbstripout-0.3.0.drv-0/nbstripout-0.3.0
usage: nix_run_setup.py [global_opts] cmd1 [cmd1_opts] [cmd2 [cmd2_opts] ...]
   or: nix_run_setup.py --help [cmd1 cmd2 ...]
   or: nix_run_setup.py --help-commands
   or: nix_run_setup.py cmd --help

error: invalid command 'bdist_wheel'
builder for ‘/nix/store/a69m2jsni183lkg0nlbwfjzx6gqrc8dc-python3.5-nbstripout-0.3.0.drv’ failed with exit code 1
error: build of ‘/nix/store/a69m2jsni183lkg0nlbwfjzx6gqrc8dc-python3.5-nbstripout-0.3.0.drv’ failed
The invocation of "nix-build -A python27Packages.nbstripout -A python35Packages.nbstripout -A python35Packages.pytest-cram -A python27Packages.pytest-cram /etc/nixpkgs" failed
```
