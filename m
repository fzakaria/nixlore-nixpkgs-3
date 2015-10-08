From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pylibconfig: init at 0.2.4
Date: Thu, 08 Oct 2015 07:59:29 +0000
Message-ID: <10276.c146449417@nixpkgs.nixlore.dev>
In-Reply-To: <10276@nixpkgs.nixlore.dev>
References: <10276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10276#issuecomment-146449417
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests are not distributed in the archive:

``` sh
$ curl https://pypi.python.org/packages/source/p/pylibconfig2/pylibconfig2-0.2.4.tar.gz | tar tz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  5161  100  5161    0     0  25369      0 --:--:-- --:--:-- --:--:-- 25299
pylibconfig2-0.2.4/
pylibconfig2-0.2.4/PKG-INFO
pylibconfig2-0.2.4/pylibconfig2/
pylibconfig2-0.2.4/pylibconfig2/__init__.py
pylibconfig2-0.2.4/pylibconfig2/conf_types.py
pylibconfig2-0.2.4/pylibconfig2/parsing.py
pylibconfig2-0.2.4/pylibconfig2.egg-info/
pylibconfig2-0.2.4/pylibconfig2.egg-info/dependency_links.txt
pylibconfig2-0.2.4/pylibconfig2.egg-info/PKG-INFO
pylibconfig2-0.2.4/pylibconfig2.egg-info/SOURCES.txt
pylibconfig2-0.2.4/pylibconfig2.egg-info/top_level.txt
pylibconfig2-0.2.4/README.rst
pylibconfig2-0.2.4/setup.cfg
pylibconfig2-0.2.4/setup.py
```

The github repo do not seem to have proper tags for realeases. I could browse the history to find a proper point for this release and go with something like that:

``` sh
$ curl https://codeload.github.com/heinzK1X/pylibconfig2/tar.gz/d1cad286ce1c54135117c809881fbef1f4d674d0 | tar tz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 18324  100 18324    0     0  30655      0 --:--:-- --:--:-- --:--:-- 30642
pylibconfig2-d1cad286ce1c54135117c809881fbef1f4d674d0/
pylibconfig2-d1cad286ce1c54135117c809881fbef1f4d674d0/.gitignore
pylibconfig2-d1cad286ce1c54135117c809881fbef1f4d674d0/.travis.yml
pylibconfig2-d1cad286ce1c54135117c809881fbef1f4d674d0/LICENSE
pylibconfig2-d1cad286ce1c54135117c809881fbef1f4d674d0/README.rst
pylibconfig2-d1cad286ce1c54135117c809881fbef1f4d674d0/pylibconfig2/
pylibconfig2-d1cad286ce1c54135117c809881fbef1f4d674d0/pylibconfig2/__init__.py
pylibconfig2-d1cad286ce1c54135117c809881fbef1f4d674d0/pylibconfig2/conf_types.py
pylibconfig2-d1cad286ce1c54135117c809881fbef1f4d674d0/pylibconfig2/parsing.py
pylibconfig2-d1cad286ce1c54135117c809881fbef1f4d674d0/pylibconfig2/test/
pylibconfig2-d1cad286ce1c54135117c809881fbef1f4d674d0/pylibconfig2/test/__init__.py
pylibconfig2-d1cad286ce1c54135117c809881fbef1f4d674d0/pylibconfig2/test/test.py
pylibconfig2-d1cad286ce1c54135117c809881fbef1f4d674d0/requirements.txt
pylibconfig2-d1cad286ce1c54135117c809881fbef1f4d674d0/setup.py
```

but I usually prefer to stay with the published archive.
