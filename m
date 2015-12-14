From: "jcf" <jcf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Darwin: can't install mu
Date: Mon, 14 Dec 2015 23:18:21 +0000
Message-ID: <11723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11723
X-GitHub-Login: jcf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `mu` can't be installed because a temporary name can't be created:

```
Cannot create temporary name for prefix: Bad file descriptor, mu4e-actions.elc
```

I'll continue troubleshooting, but wanted to create an issue in case anyone else comes across this issue. I'm running the latest version of El Capitan `10.11.2 (15C50)`. To reproduce on my Mac I just have to run `nix-env -i mu`.

```
$ uname -a
Darwin mbp.local 15.2.0 Darwin Kernel Version 15.2.0: Fri Nov 13 19:56:56 PST 2015; root:xnu-3248.20.55~2/RELEASE_X86_64 x86_64

$ nix-env --version
nix-env (Nix) 1.10

$ git describe # in nixpkgs repo
15.09-beta-5857-gecc0c30
```

Full output can be found in this gist: https://gist.github.com/jcf/ce6a50b92dcdebac57ad

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11723
