From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spyder: 2.2.5 -> 2.3.6
Date: Sat, 29 Aug 2015 15:25:30 +0000
Message-ID: <9174.c135999170@nixpkgs.nixlore.dev>
In-Reply-To: <9174@nixpkgs.nixlore.dev>
References: <9174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9174#issuecomment-135999170
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spyder with python3 fails to start:
```
$ /nix/store/s3ipql0iijfir98akcv53wa4mb66079x-spyder-2.3.6/bin/spyder3
Traceback (most recent call last):
  File "/nix/store/s3ipql0iijfir98akcv53wa4mb66079x-spyder-2.3.6/bin/.spyder3-wrapped", line 3, in <module>
    from spyderlib import start_app
  File "/nix/store/s3ipql0iijfir98akcv53wa4mb66079x-spyder-2.3.6/lib/python3.3/site-packages/spyderlib/start_app.py", line 13, in <module>
    from spyderlib.config import CONF
  File "/nix/store/s3ipql0iijfir98akcv53wa4mb66079x-spyder-2.3.6/lib/python3.3/site-packages/spyderlib/config.py", line 22, in <module>
    from spyderlib.utils import iofuncs, codeanalysis
  File "/nix/store/s3ipql0iijfir98akcv53wa4mb66079x-spyder-2.3.6/lib/python3.3/site-packages/spyderlib/utils/iofuncs.py", line 163, in <module>
    import scipy.io as spio
  File "/nix/store/6spjrd6ypf3fdx55fpnj6xikln9mrgav-python3.3-scipy-0.15.1/lib/python3.3/site-packages/scipy/io/__init__.py", line 85, in <module>
    from .matlab import loadmat, savemat, whosmat, byteordercodes
  File "/nix/store/6spjrd6ypf3fdx55fpnj6xikln9mrgav-python3.3-scipy-0.15.1/lib/python3.3/site-packages/scipy/io/matlab/__init__.py", line 13, in <module>
    from .mio import loadmat, savemat, whosmat
  File "/nix/store/6spjrd6ypf3fdx55fpnj6xikln9mrgav-python3.3-scipy-0.15.1/lib/python3.3/site-packages/scipy/io/matlab/mio.py", line 12, in <module>
    from .miobase import get_matfile_version, docfiller
  File "/nix/store/6spjrd6ypf3fdx55fpnj6xikln9mrgav-python3.3-scipy-0.15.1/lib/python3.3/site-packages/scipy/io/matlab/miobase.py", line 22, in <module>
    from scipy.misc import doccer
  File "/nix/store/6spjrd6ypf3fdx55fpnj6xikln9mrgav-python3.3-scipy-0.15.1/lib/python3.3/site-packages/scipy/misc/__init__.py", line 58, in <module>
    from .pilutil import *
  File "/nix/store/6spjrd6ypf3fdx55fpnj6xikln9mrgav-python3.3-scipy-0.15.1/lib/python3.3/site-packages/scipy/misc/pilutil.py", line 19, in <module>
    from PIL import Image, ImageFilter
  File "/nix/store/09mp30m5fpp0dmi3nvp5abxlqi4gsy09-python2.7-PIL-1.1.7/lib/python2.7/site-packages/PIL/Image.py", line 57
    except ImportError, v:
                      ^
SyntaxError: invalid syntax
```
