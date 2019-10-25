From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-backup: init at 0.2.0
Date: Fri, 25 Oct 2019 01:44:16 +0000
Message-ID: <71898.r306945926@nixpkgs.nixlore.dev>
In-Reply-To: <71898@nixpkgs.nixlore.dev>
References: <71898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71898#pullrequestreview-306945926
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
```
[4 built, 2 copied (0.1 MiB), 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/71898
1 package were build:
git-backup
```
Just curious about this though:
```
[nix-shell:~/.cache/nix-review/pr-71898]$ git backup
error: The following required arguments were not provided:
    <source>

USAGE:
    git-backup [FLAGS] [OPTIONS] <source> [destination]

For more information try --help

[nix-shell:~/.cache/nix-review/pr-71898]$ git backup --help
No manual entry for git-backup
```
looks like it's trying to reference some man pages which aren't getting installed. Does the build generate any? I don't see anything in the source, as far as man pages go

I know git like's to use man pages, could be that this project doesn't have any. Which is okay

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
