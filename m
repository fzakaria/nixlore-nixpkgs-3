From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapPython breaks python programs that uses parantheses around future imports
Date: Mon, 14 May 2018 15:12:06 +0000
Message-ID: <40427.c388853050@nixpkgs.nixlore.dev>
In-Reply-To: <40427@nixpkgs.nixlore.dev>
References: <40427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40427#issuecomment-388853050
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An ugly but perhaps simpler workaround is to keep the unmodified original script in a separate file and run it with `exec`?

```python
import sys
import site
import functools
sys.argv[0] = '/nix/store/fra846qvw6k6l9lrwc7n7zw4v90rfc38-bcc-0.5.0/share/bcc/tools/deadlock_detector'
functools.reduce(lambda k, p: site.addsitedir(p, k), ['/nix/store/fra846qvw6k6l9lrwc7n7zw4v90rfc38-bcc-0.5.0/lib/python2.7/site-packages','/nix/store/fr7xxi5dmnrlvha5gmg3fv92lchy268v-python2.7-netaddr-0.7.19/lib/python2.7/site-packages','/nix/store/4d57d7z2y38k62ibb20iha8d99bqbibw-python2.7-setuptools-39.0.1/lib/python2.7/site-packages'], site._init_pathinfo())
exec(compile(open('original_script.py', 'r').read(), 'original_script.py', 'exec'))
```

Or with [`runpy.run_path`](https://docs.python.org/3/library/runpy.html#runpy.run_path):

```python
import sys
import site
import functools
import runpy
sys.argv[0] = '/nix/store/fra846qvw6k6l9lrwc7n7zw4v90rfc38-bcc-0.5.0/share/bcc/tools/deadlock_detector'
functools.reduce(lambda k, p: site.addsitedir(p, k), ['/nix/store/fra846qvw6k6l9lrwc7n7zw4v90rfc38-bcc-0.5.0/lib/python2.7/site-packages','/nix/store/fr7xxi5dmnrlvha5gmg3fv92lchy268v-python2.7-netaddr-0.7.19/lib/python2.7/site-packages','/nix/store/4d57d7z2y38k62ibb20iha8d99bqbibw-python2.7-setuptools-39.0.1/lib/python2.7/site-packages'], site._init_pathinfo())
runpy.run_path('original_script.py', run_name=__name__)
```
