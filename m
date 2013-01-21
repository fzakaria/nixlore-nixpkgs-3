From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: properly handle filenames with spaces in patchShebangs (stdenv)
Date: Mon, 21 Jan 2013 12:02:27 +0000
Message-ID: <274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might have encountered the first filenames in the store that actually have spaces:

```
patching script interpreter paths
sed: can't read /nix/store/bqhb0lccs846840cigrkqaik5xwcqjqy-distribute-0.6.34/lib/python2.7/site-packages/distribute-0.6.34-py2.7.egg/setuptools/script: No such file or directory
sed: can't read template.py: No such file or directory
/nix/store/bqhb0lccs846840cigrkqaik5xwcqjqy-distribute-0.6.34/lib/python2.7/site-packages/distribute-0.6.34-py2.7.egg/setuptools/command/easy_install.py: interpreter changed from python to /nix/store/7v9ml6nr65l6iilzifxi2i5p3kjnlpys-python-2.7.3/bin/python
sed: can't read /nix/store/bqhb0lccs846840cigrkqaik5xwcqjqy-distribute-0.6.34/lib/python2.7/site-packages/distribute-0.6.34-py2.7.egg/setuptools/script: No such file or directory
sed: can't read template: No such file or directory
sed: can't read (dev).py: No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274
