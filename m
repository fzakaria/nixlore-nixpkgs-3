From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: Add ZSH Support
Date: Sat, 17 Jan 2015 16:38:58 +0000
Message-ID: <5726.c70373459@nixpkgs.nixlore.dev>
In-Reply-To: <5726@nixpkgs.nixlore.dev>
References: <5726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5726#issuecomment-70373459
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's actually 4 lines difference. ZSH's command_not_found_handler falls back on its default handler when you return an error code (which is typically printing: "zsh: command not found: <program>", where Bash's doesn't. This is why I needed to remove the echo statement in the final else clause, otherwise you could get redundant output like this:
```
make: command not found
zsh: command not found: make
```
The 'else return 127' in the nested if had to removed for a similar reason, otherwise you'd get output like this:
```
The program ‘make’ is currently not installed. You can install it by typing:
  nix-env -i gnumake
zsh: command not found: make
```
I understand the desire for DRY, but in this case it just seems simpler to separate them since the semantics of command-not-found are different in bash and zsh. Additionally, ZSH is a special case in that its syntax is somewhat compatible with Bash. If we support other shells like Fish in the future, they will have to be separate anyway, so the benefit of abstracting here is marginal.
