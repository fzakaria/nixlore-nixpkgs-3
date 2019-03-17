From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: too many subdirs included in load-path
Date: Sun, 17 Mar 2019 21:03:12 +0000
Message-ID: <57622.c473714548@nixpkgs.nixlore.dev>
In-Reply-To: <57622@nixpkgs.nixlore.dev>
References: <57622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57622#issuecomment-473714548
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it working with the following:

```
    # Include .nosearch file.
    realgud = super.realgud.overrideAttrs(attrs: {
      version = "20190121.1943";
      src = pkgs.fetchFromGitHub {
        owner = "realgud";
        repo = "realgud";
        rev = "1da5f2b5161bd5d5671b38ab182084e2d89e7c45";
        sha256 = "19ijc3v1wz01631hyc3x1bgx9kczhdzc99jlxxfq9y5yr8p1s2qa";
        # date = 2019-01-21T19:43:49-05:00;
      };

      recipe = pkgs.writeText "recipe" ''
        (realgud
        :fetcher github
        :repo "realgud/realgud"
        :files ("realgud.el" "realgud/.nosearch"
        ("realgud/common"             "realgud/common/*.el")
        ("realgud/common/buffer"      "realgud/common/buffer/*.el")
        ("realgud/debugger/bashdb"    "realgud/debugger/bashdb/*.el")
        ("realgud/debugger/gdb"       "realgud/debugger/gdb/*.el")
        ("realgud/debugger/gub"       "realgud/debugger/gub/*.el")
        ("realgud/debugger/ipdb"      "realgud/debugger/ipdb/*.el")
        ("realgud/debugger/jdb"       "realgud/debugger/jdb/*.el")
        ("realgud/debugger/kshdb"     "realgud/debugger/kshdb/*.el")
        ("realgud/debugger/nodejs"    "realgud/debugger/nodejs/*.el")
        ("realgud/debugger/pdb"       "realgud/debugger/pdb/*.el")
        ("realgud/debugger/perldb"    "realgud/debugger/perldb/*.el")
        ("realgud/debugger/rdebug"    "realgud/debugger/rdebug/*.el")
        ("realgud/debugger/remake"    "realgud/debugger/remake/*.el")
        ("realgud/debugger/trepan"    "realgud/debugger/trepan/*.el")
        ("realgud/debugger/trepan.pl" "realgud/debugger/trepan.pl/*.el")
        ("realgud/debugger/trepan2"   "realgud/debugger/trepan2/*.el")
        ("realgud/debugger/trepan3k"  "realgud/debugger/trepan3k/*.el")
        ("realgud/debugger/trepanjs"  "realgud/debugger/trepanjs/*.el")
        ("realgud/debugger/zshdb"     "realgud/debugger/zshdb/*.el")
        ("realgud/lang" "realgud/lang/*.el")))
       '';
    });
```

Will try to open a PR to MELPA.
