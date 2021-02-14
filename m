From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sourcehut: include module
Date: Sun, 14 Feb 2021 18:57:56 +0000
Message-ID: <65109.c778824132@nixpkgs.nixlore.dev>
In-Reply-To: <65109@nixpkgs.nixlore.dev>
References: <65109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65109#issuecomment-778824132
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to update some of the available settings, but the existing setup seems to function (https://todo.srht.tomberek.info/).

Registration + email works.
git: https://git.srht.tomberek.info/~tomberek2/thing
todo: https://todo.srht.tomberek.info/~tomberek2/something-to-track

There are some fiddly things. The current one:
git update hooks don't seem to be called with the right Arg[0]: https://git.sr.ht/~sircmpwn/git.sr.ht/commit/84afd9d7b0298b6b418684daf7feab7f74635fa1#gitsrht-update-hook/main.go-1-31 And I get errors like:
```
Enumerating objects: 11, done.
Counting objects: 100% (11/11), done.
Delta compression using up to 4 threads
Compressing objects: 100% (11/11), done.
Writing objects: 100% (11/11), 10.05 KiB | 3.35 MiB/s, done.
Total 11 (delta 4), reused 0 (delta 0), pack-reused 0
remote: Unknown git hook /nix/store/jzad97p554fhb589027igf1rrfmabr1b-python3.8-gitsrht-0.61.10/bin/gitsrht-update-hook
To git.srht.tomberek.info:~tomberek2/sourcehut-nix
 ! [remote rejected] master -> master (pre-receive hook declined)
error: failed to push some refs to 'git.srht.tomberek.info:~tomberek2/sourcehut-nix'
```
