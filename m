From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python35Packages.acd_cli not installable
Date: Mon, 11 Jan 2016 14:35:25 +0000
Message-ID: <12294.c170570427@nixpkgs.nixlore.dev>
In-Reply-To: <12294@nixpkgs.nixlore.dev>
References: <12294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12294#issuecomment-170570427
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, tried preparing the fix and realized that the wrapper is broken (was testing with acd_cli.py before). I'm not familiar with the python nixisms yet so any clues would be helpful. Thanks!
```
[kranium@silverspark:~]$ acd_cli
Traceback (most recent call last):
  File "/nix/store/fzf9aaqhmlx63c2picvqg4w0ylhcn68r-python3.5-acd_cli-0.3.1/bin/.acd_cli-wrapped", line 8, in <module>
    from acd_cli import main
  File "/nix/store/fzf9aaqhmlx63c2picvqg4w0ylhcn68r-python3.5-acd_cli-0.3.1/bin/acd_cli.py", line 2
    export PYTHONPATH=/nix/store/fzf9aaqhmlx63c2picvqg4w0ylhcn68r-python3.5-acd_cli-0.3.1/lib/python3.5/site-packages:/nix/store/npfgbyijs2hlyrcazqfzycy4mcslb09q-python3.5-appdirs-1.4.0/lib/python3.5/site-packages:/nix/store/8wdrsykzvq9w079yq1h5hwj7n5s5cj1v-python3-3.5.1/lib/python3.5/site-packages:/nix/store/z0rcnj8m2cqg3n7bvsyi5mg16719j45y-python3.5m-setuptools-18.2/lib/python3.5/site-packages:/nix/store/jsh48vl2jfxgzdp9l9qzmhacgcj1d6ma-python3.5-colorama-0.3.3/lib/python3.5/site-packages:/nix/store/nfr8bkxh1irmq2rdicl0hr15zrqm80nn-python3.5-dateutil-2.4.2/lib/python3.5/site-packages:/nix/store/g4g97s5l6cck5464255366dnc56gdfw9-python3.5-six-1.10.0/lib/python3.5/site-packages:/nix/store/jcg52254ibcaw8xqr83maj5yz4w4rhhl-python3.5-requests-2.8.1/lib/python3.5/site-packages:/nix/store/w0idcw6zkpy1gknl1r7xp0zgnl51vgjg-python3.5-requests-toolbelt-0.4.0/lib/python3.5/site-packages:/nix/store/00qakg8i9lf20khwidysd3sa9yrcsw5g-python3.5-SQLAlchemy-0.9.9/lib/python3.5/site-packages${PYTHONPATH:+':'}$PYTHONPATH
                    ^
SyntaxError: invalid syntax
```
