From: "yvesf" <yvesf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: my-env sets TZ variable to "" even if it was not set to any value before
Date: Tue, 17 Mar 2015 18:34:13 +0000
Message-ID: <6859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6859
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In file nixpkgs/pkgs/misc/my-env/loadenv.sh  `"$TZ"` should be only set if it was set before. 

Setting TZ to `""` is different from not setting it at all.

``` bash
[ -n "$OLDTZ" ] && export TZ="$OLDTZ"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6859
