From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: create fetchpypi function that generates name based urls for the prefetch sheme
Date: Sun, 29 Jan 2017 10:41:04 +0000
Message-ID: <22256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22256
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

followup to #21637

modern pypi supports name based dispatch of different distribution types,

based on the distribution name, the distribution type (source, py2, py3, py2.3) and some extra details, 
pypi can be asked for the real file

however the current mirror url for pypi hardcodes the type source

```
fetchpypi = {name, version, type ? "source"}: ...
```

since nixos will always require building binary wheels, it seems sensible to have functions fitting the python

```
python.fetchWheel # choosing py2/py3 type based on python version
python.fetchUniversalWheel # for the py2.py3 type
python.fetchSdist # chooses source tarball
python.fetchSdistZip # for stranger uploads
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22256
