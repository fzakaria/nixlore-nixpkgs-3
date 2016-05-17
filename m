From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: remove only .git folder
Date: Tue, 17 May 2016 19:44:06 +0000
Message-ID: <15469.c219831322@nixpkgs.nixlore.dev>
In-Reply-To: <15469@nixpkgs.nixlore.dev>
References: <15469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15469#issuecomment-219831322
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does:
```
» nix-build -A gnulib.src --hash --check
checking path(s) ‘/nix/store/7m5gabs2qqzal8f08klrqqbrcp00qm19-gnulib-92b60e6’
exporting http://git.savannah.gnu.org/r/gnulib.git (rev 92b60e61666f008385d9b7f7443da17c7a44d1b1) into /nix/store/0n0a49xpjzvjsfipzr4azwyrx8l3qwfc-gnulib-92b60e6
Initialized empty Git repository in /nix/store/0n0a49xpjzvjsfipzr4azwyrx8l3qwfc-gnulib-92b60e6/.git/
remote: Counting objects: 166900, done.        
remote: Compressing objects: 100% (24346/24346), done.        
remote: Total 166900 (delta 142542), reused 166827 (delta 142496)        
Receiving objects: 100% (166900/166900), 31.47 MiB | 2.00 MiB/s, done.
Resolving deltas: 100% (142542/142542), done.
From http://git.savannah.gnu.org/r/gnulib
 * [new branch]      EMACS_21_1_RC -> origin/EMACS_21_1_RC
<snip>
Switched to a new branch 'fetchgit'
removing `.git'...
warning: rewriting hashes in ‘/nix/store/7m5gabs2qqzal8f08klrqqbrcp00qm19-gnulib-92b60e6’; cross fingers
output path ‘/nix/store/7m5gabs2qqzal8f08klrqqbrcp00qm19-gnulib-92b60e6’ has r:sha256 hash ‘0sa1dndvaxhw0zyc19al5cmpgzlwnnznjz89lw1b4vj3xn7avjnr’ when ‘0xpxq8vqdl0niib961dnsrgjq6kbpyap6nnydzp15dvzfhzgz189’ was expected
error: build of ‘/nix/store/wdn8nk25l0dczjnwlr67f2yslzvij719-gnulib-92b60e6.drv’ failed
```
