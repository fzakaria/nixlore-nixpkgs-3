From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xonsh: source NixOS environment
Date: Tue, 21 Apr 2020 22:11:55 +0000
Message-ID: <84330.c617440555@nixpkgs.nixlore.dev>
In-Reply-To: <84330@nixpkgs.nixlore.dev>
References: <84330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84330#issuecomment-617440555
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  There is only one issue I noticed: the warning about aliases (only `ls` for me) beign ignored because they would override a xonsh built-in alias. I'm not sure which option between ignoring with `--suppress-skip-message` or overwriting with `--overwrite-alias` is better but the warning is pretty annoying if you are using this as your daily shell.

Xonsh doesn't distinguish between aliases and its builtin functions:
```python
>>> aliases
xonsh.aliases.Aliases(
{'EOF': <function xonsh.aliases.xonsh_exit>,
 'bg': <function xonsh.jobs.bg>,
 'cd': <function xonsh.dirstack.cd>,
 'completer': <function xonsh.completers._aliases.completer_alias>,
 'dirs': <function xonsh.dirstack.dirs>,
 'egrep': ['egrep', '--color=auto'],
 'exec': <function xonsh.aliases.xexec>,
 'exit': <function xonsh.aliases.xonsh_exit>,
 'fg': <function xonsh.jobs.fg>,
 'fgrep': ['fgrep', '--color=auto'],
 'grep': ['grep', '--color=auto'],
 'history': <function xonsh.history.main.history_main>,
 'ipynb': ['jupyter', 'notebook', '--no-browser'],
 'jobs': <function xonsh.jobs.jobs>,
 'popd': <function xonsh.dirstack.popd>,
 'pushd': <function xonsh.dirstack.pushd>,
 'quit': <function xonsh.aliases.xonsh_exit>,
 'replay': <function xonsh.replay.replay_main>,
 'scp-resume': ['rsync', '--partial', '-h', '--progress', '--rsh=ssh'],
 'showcmd': <function xonsh.aliases.showcmd>,
 'source': <function xonsh.aliases.source_alias>,
 'source-bash': ['source-foreign', 'bash', '--sourcer=source'],
 'source-cmd': <function xonsh.aliases.source_cmd>,
 'source-foreign': <function xonsh.aliases.source_foreign>,
 'source-zsh': ['source-foreign', 'zsh', '--sourcer=source'],
 'timeit': <function xonsh.timings.timeit_alias>,
 'trace': <function xonsh.aliases.trace>,
 'which': <function xonsh.xoreutils.which.which>,
 'xexec': <function xonsh.aliases.xexec>,
 'xonfig': <function xonsh.aliases.xonfig>,
 'xonsh-reset': <function xonsh.aliases.xonsh_reset>,
 'xontrib': <function xonsh.xontribs.xontribs_main>,
 'xpip': ['sudo',
  '/nix/store/ljbn79cwlwvrlmqil0nk4zvf043ph592-python3-3.7.5/bin/python3.7',
  '-m',
  'pip']})
```
Therefore, I'm reluctant to `--overwrite-alias` which potentially would let the NixOS environment silently override important xonsh commands.

On the other hand, `--suppress-skip-message` could silently discard aliases the user specified in NixOS option [`environment.shellAliases`](https://nixos.org/nixos/options.html#environment.shellAliases).

Thus I think we should gracefully handle the known alias collision(s), but have that warning message appear again for unexpected collisions. For an otherwise default configuration, `ls` seems indeed to be the only colliding alias name.

Xonsh sets [`ls` to `ls --color=auto -v`](https://github.com/xonsh/xonsh/blob/0.9.17/xonsh/aliases.py#L861) while Bash picks up the `ls` alias `ls --color=tty` [from a `environment.shellAliases` default override value](https://github.com/NixOS/nixpkgs/blob/347e2512613/nixos/modules/config/shells-environment.nix#L171). Those are similar enough that it shouldn't much matter, which one we choose. I arbitrarily decided to keep xonsh's and have implemented that in [this change](https://github.com/NixOS/nixpkgs/compare/57a56afdd5ea589ffbd5fdb0eeef9638dc9e9601..347e2512613b08d68909226f2f23763e818857d0) to this PR.
