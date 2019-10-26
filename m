From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mu-repo: init at 1.8.0
Date: Sat, 26 Oct 2019 10:59:01 +0000
Message-ID: <71992.c546592520@nixpkgs.nixlore.dev>
In-Reply-To: <71992@nixpkgs.nixlore.dev>
References: <71992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71992#issuecomment-546592520
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could take a look at [a test failure on darwin](https://logs.nix.ci/?key=nixos/nixpkgs.71992&attempt_id=acba5f73-bd26-4385-a2a1-5584773d315c)?
```
E               subprocess.CalledProcessError: Command '['git', 'rev-parse', '--abbrev-ref', 'HEAD']' returned non-zero exit status 128.
/nix/store/jn8dic1klsd1d550wb682ssnq9wsffg5-python3-3.7.5/lib/python3.7/subprocess.py:512: CalledProcessError
----------------------------- Captured stdout call -----------------------------
Initialized empty Git repository in /private/tmp/nix-build-mu-repo-1.8.0.drv-0/source/test_temp_dir/lib/.git/
Initialized empty Git repository in /private/tmp/nix-build-mu-repo-1.8.0.drv-0/source/test_temp_dir/app/.git/
----------------------------- Captured stderr call -----------------------------
fatal: ambiguous argument 'HEAD': unknown revision or path not in the working tree.
Use '--' to separate paths from revisions, like this:
'git <command> [<revision>...] -- [<file>...]'
```
