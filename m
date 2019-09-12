From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-db: set less as default pager
Date: Thu, 12 Sep 2019 10:07:28 +0000
Message-ID: <68401.c530758310@nixpkgs.nixlore.dev>
In-Reply-To: <68401@nixpkgs.nixlore.dev>
References: <68401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68401#issuecomment-530758310
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be problematic when less isn't available? It certainly is included in a basic installation of NixOS, but I'm not sure about funkier stuff like alpine for instance.
```
$ PAGER=nonexistent-pager man less
/run/current-system/sw/bin/man: can't execute nonexistent-pager: No such file or directory
/run/current-system/sw/bin/man: command exited with status 255: sed -e '/^[[:space:]]*$/{ N; /^[[:space:]]*\n[[:space:]]*$/D; }' | (cd <fd 3> && LESS=-ix8RmPm Manual page less(1) ?ltline %lt?L/%L.:byte %bB?s/%s..?e (END):?pB %pB\%.. (press h for help or q to quit)$PM Manual page less(1) ?ltline %lt?L/%L.:byte %bB?s/%s..?e (END):?pB %pB\%.. (press h for help or q to quit)$ MAN_PN=less(1) nonexistent-pager)
```
Then again, I guess it's an obscure enough case that a user who doesn't have less available will be able to tell that they can install less to fix this, so I wouldn't be opposed to this change.
