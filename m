From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 2.7 Full: sqlite3 module doesn't work in virtualenv
Date: Thu, 17 Apr 2014 17:03:07 +0000
Message-ID: <492.c40737320@nixpkgs.nixlore.dev>
In-Reply-To: <492@nixpkgs.nixlore.dev>
References: <492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492#issuecomment-40737320
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's an easier way. We can get virtualenv to create a sitecustomize.py with:

```
import sys
sys.path.append("/nix/store/7j2sss6x13p7mxm3wwf7jhdjjj9k8vrq-python-2.7.6-wrapper/lib/python2.7/site-packages")
```
