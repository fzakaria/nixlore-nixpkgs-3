From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggested nox-review invocation in the PR template doesn't work
Date: Sat, 23 Sep 2017 02:02:46 +0000
Message-ID: <29684.c331602406@nixpkgs.nixlore.dev>
In-Reply-To: <29684@nixpkgs.nixlore.dev>
References: <29684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29684#issuecomment-331602406
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@madjar could that be caused by the last upgrade (#29477)?

Seems like `wip` changed to `_` for some reason:
```bash
[nix-shell]$ nox-review --help
Usage: nox-review [OPTIONS] COMMAND [ARGS]...

  Review a change by building the touched commits

Options:
  -k, --keep-going  Keep going in case of failed builds
  --dry-run         Don't actually build packages, just print the commands
                    that would have been run
  --help            Show this message and exit.

Commands:
  _   difference between working tree and a commit
  pr  changes in a pull request

```
