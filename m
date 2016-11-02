From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] qutebrowser: fix wrapper
Date: Wed, 02 Nov 2016 16:08:11 +0000
Message-ID: <20095.c257912510@nixpkgs.nixlore.dev>
In-Reply-To: <20095@nixpkgs.nixlore.dev>
References: <20095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20095#issuecomment-257912510
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not familiar with python wrappers, but `...qutebrowser-wrapped-wrapped-wrapped` look funky as it has 2 times the `import sys` line with differents `argv[0]`:

```
#!/nix/store/y23hsampcyaad80f126482zpzpw8jspv-python3-3.5.2/bin/python3.5m

# -*- coding: utf-8 -*-
import sys;import site;import functools;sys.argv[0] = '..qutebrowser-wrapped-wrapped';functools.reduce(lambda k, p: site.addsitedir(p, k), ['/nix/store/sd847dfr0cv6wmp7ssnnzzx459cra0gr-qutebrowser-0.8.2/lib/python3.5/site-packages','/nix/store/3wgxmqrlhfqmv5gfhq157a2a01qrzdq2-python3.5-PyYAML-3.12/lib/python3.5/site-packages','/nix/store/jza3h3vn4pdrszlm0mfwllzqhd0hjimd-python3.5-setuptools-26.1.1/lib/python3.5/site-packages','/nix/store/i9b0lydwhif3nqzaj382cyi9nswvyv22-python3.5-PyQt-5.6/lib/python3.5/site-packages','/nix/store/8f5j8frqrzadkf3s65wn14302vxmxhmy-python3.5-sip-4.18.1/lib/python3.5/site-packages','/nix/store/kzp02lvnq9k0xxlybr870mrm6x2m3l9k-python3.5-Jinja2-2.8/lib/python3.5/site-packages','/nix/store/d4l6ylcpz1v2czpwz43w1yk9mj3nykxs-python3.5-markupsafe-0.23/lib/python3.5/site-packages','/nix/store/ymv1vpjkcf064z547v3gpn2cx70vzw38-python3.5-Pygments-2.1.3/lib/python3.5/site-packages','/nix/store/ri1am3b46fz4l9xkvhpx9igfh7v2qa7p-python3.5-docutils-0.12/lib/python3.5/site-packages','/nix/store/1ni2khagw5b6802aj8abqyn0m8bvdawj-python3.5-pypeg2-2.15.2/lib/python3.5/site-packages','/nix/store/l7vi31rc2bb18sga1dvk4zxjpwrnp7nk-python3.5-cssutils-0.9.9/lib/python3.5/site-packages'], site._init_pathinfo());
import sys;import site;import functools;sys.argv[0] = '.qutebrowser-wrapped';functools.reduce(lambda k, p: site.addsitedir(p, k), ['/nix/store/sd847dfr0cv6wmp7ssnnzzx459cra0gr-qutebrowser-0.8.2/lib/python3.5/site-packages','/nix/store/3wgxmqrlhfqmv5gfhq157a2a01qrzdq2-python3.5-PyYAML-3.12/lib/python3.5/site-packages','/nix/store/jza3h3vn4pdrszlm0mfwllzqhd0hjimd-python3.5-setuptools-26.1.1/lib/python3.5/site-packages','/nix/store/i9b0lydwhif3nqzaj382cyi9nswvyv22-python3.5-PyQt-5.6/lib/python3.5/site-packages','/nix/store/8f5j8frqrzadkf3s65wn14302vxmxhmy-python3.5-sip-4.18.1/lib/python3.5/site-packages','/nix/store/kzp02lvnq9k0xxlybr870mrm6x2m3l9k-python3.5-Jinja2-2.8/lib/python3.5/site-packages','/nix/store/d4l6ylcpz1v2czpwz43w1yk9mj3nykxs-python3.5-markupsafe-0.23/lib/python3.5/site-packages','/nix/store/ymv1vpjkcf064z547v3gpn2cx70vzw38-python3.5-Pygments-2.1.3/lib/python3.5/site-packages','/nix/store/ri1am3b46fz4l9xkvhpx9igfh7v2qa7p-python3.5-docutils-0.12/lib/python3.5/site-packages','/nix/store/1ni2khagw5b6802aj8abqyn0m8bvdawj-python3.5-pypeg2-2.15.2/lib/python3.5/site-packages','/nix/store/l7vi31rc2bb18sga1dvk4zxjpwrnp7nk-python3.5-cssutils-0.9.9/lib/python3.5/site-packages'], site._init_pathinfo());
import re
import sys

from qutebrowser.qutebrowser import main

if __name__ == '__main__':
    sys.argv[0] = re.sub(r'(-script\.pyw|\.exe)?$', '', sys.argv[0])
    sys.exit(main())
```

So maybe the cause is in the python wrappers?
