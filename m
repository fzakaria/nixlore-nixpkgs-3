From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.drmaa: init at 0.7.9
Date: Sat, 24 Nov 2018 19:40:16 +0000
Message-ID: <50900.c441390962@nixpkgs.nixlore.dev>
In-Reply-To: <50900@nixpkgs.nixlore.dev>
References: <50900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50900#issuecomment-441390962
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to open this I get the following error message:
```
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/sxbibflcy8kl659mc2vxr7p8pkpy36bm-python-2.7.15-env/lib/python2.7/site-packages/drmaa/__init__.py", line 65, in <module>
    from .session import JobInfo, JobTemplate, Session
  File "/nix/store/sxbibflcy8kl659mc2vxr7p8pkpy36bm-python-2.7.15-env/lib/python2.7/site-packages/drmaa/session.py", line 39, in <module>
    from drmaa.helpers import (adapt_rusage, Attribute, attribute_names_iterator,
  File "/nix/store/sxbibflcy8kl659mc2vxr7p8pkpy36bm-python-2.7.15-env/lib/python2.7/site-packages/drmaa/helpers.py", line 36, in <module>
    from drmaa.wrappers import (drmaa_attr_names_t, drmaa_attr_values_t,
  File "/nix/store/sxbibflcy8kl659mc2vxr7p8pkpy36bm-python-2.7.15-env/lib/python2.7/site-packages/drmaa/wrappers.py", line 54, in <module>
    '{0}').format(_drmaa_lib_env_name))
RuntimeError: Could not find drmaa library.  Please specify its full path using the environment variable DRMAA_LIBRARY_PATH
```
As we aim to produce pure package builds I'd suggest to patch the software to ensure that `libdrmaa` can be found by the python module.
