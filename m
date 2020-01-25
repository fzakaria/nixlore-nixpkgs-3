From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: init at rc2
Date: Sat, 25 Jan 2020 22:42:41 +0000
Message-ID: <78482.c578449845@nixpkgs.nixlore.dev>
In-Reply-To: <78482@nixpkgs.nixlore.dev>
References: <78482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78482#issuecomment-578449845
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly the `tar` (resp. `gzip`) programs don't produce reproducible output when used on different platforms. I get completely different hashes on the Mac. Maybe timestamps?

@DieGoldeneEnte I'll have to overhaul the unpacking still, so I'd prefer not to fix these _right now_, maybe there is a small perl script somewhere that parses the error and `perl -pi -e s///g`-s the gotten hashes in?

**EDIT**: I am writing such a script.

``` shell
$ cat fix-wanted.awk
# hash mismatch in fixed-output derivation '/nix/store/gkixca1c9jcqs0qwj0pns4gfkycjn117-Xlldb-11-init.tar.gz':
#   wanted: sha256:02gb3fbz09kyw8n71218v5v77ip559x3gqbcp8y3w6n3jpbryywa
#   got:    sha256:1cjsvyrq759hmp4cki2l2q62pdasqmjcpqkb5rdgx0rpmnrja1i2
```
``` awk
# invoke `awk -f fix-wanted.awk -F: 〈mismatch-log〉 > script.sh && sh script.sh`

/wanted: / { wanted = $3 }
/got: / { got = $3; print "git grep", wanted, "|", "awk -F: '{print $1}' | xargs perl -pi -e s/"wanted"/"got"/g" }
```
