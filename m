From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.makeWrapper: `die`?
Date: Sun, 01 Oct 2017 16:22:15 +0000
Message-ID: <29987.c333387903@nixpkgs.nixlore.dev>
In-Reply-To: <29987@nixpkgs.nixlore.dev>
References: <29987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29987#issuecomment-333387903
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, then why am I seeing this?
```bash
$ nix-build -E 'with import <nixpkgs> {}; pkgs.buildEnv { name = "dummy"; paths = []; postBuild = ". ${pkgs.makeWrapper}/nix-support/setup-hook; mkdir somedir; wrapProgram somedir";}'
these derivations will be built:
  /nix/store/jrnq61v75cm04a3k3y1kv4ygqdp9slz0-dummy.drv
building path(s) ‘/nix/store/116ggckzmd09gmgvb0dw1n8l459qmnij-dummy’
created 0 symlinks in user environment
/nix/store/c5yjzh27gv3pjkdnj2fyc587r7wvlqf7-hook/nix-support/setup-hook: line 7: die: command not found
builder for ‘/nix/store/jrnq61v75cm04a3k3y1kv4ygqdp9slz0-dummy.drv’ failed with exit code 127
error: build of ‘/nix/store/jrnq61v75cm04a3k3y1kv4ygqdp9slz0-dummy.drv’ failed
```
