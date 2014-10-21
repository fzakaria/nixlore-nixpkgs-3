From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to customize modules available to virtualenv
Date: Tue, 21 Oct 2014 10:56:17 +0000
Message-ID: <66.c59910665@nixpkgs.nixlore.dev>
In-Reply-To: <66@nixpkgs.nixlore.dev>
References: <66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66#issuecomment-59910665
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
echo $PYTHONPATH | sed 's/:/\n/g'
/nix/store/aywpgf1xys19lncj7lsanb98hn2j7id4-python2.7-virtualenvwrapper-4.3/lib/python2.7/site-packages
/nix/store/jwnhidzlb8g0cscyi459v3k1hfd3qbar-python-2.7.8/lib/python2.7/site-packages
/nix/store/rraf53baasm69j1g7dgixxkyly3b1nay-python2.7-setuptools-5.8/lib/python2.7/site-packages
/nix/store/a01fviqj14d8b6hnf93fnr4hm6ipv1j6-python2.7-distutils.cfg/lib/python2.7/site-packages
/nix/store/8zqqb4yxyr623z0h7p624gzj53bszsr8-python2.7-pbr-0.9.0/lib/python2.7/site-packages
/nix/store/ls9vwwvpq190lhhzwk35q5g2m1yw3hs2-python-recursive-pth-loader-1.0/lib/python2.7/site-packages
/nix/store/jdcyrc4p5ai2a9lrxl0vb8dnzgvx3yza-python2.7-pip-1.5.6/lib/python2.7/site-packages
/nix/store/94rhhq3d1lggx3j57xwi4mfxjrknx8ck-python2.7-stevedore-0.15/lib/python2.7/site-packages
/nix/store/zcxzdb98ix9605479aj3crnh7v9zwpqj-python2.7-virtualenv-1.11.6/lib/python2.7/site-packages
/nix/store/5319cjd4wmjfv0ik3cjlay4q4dxxlasy-python-readline-2.7.8/lib/python2.7/site-packages
/nix/store/xvcs4x0s4g06m0r6lc2340sxwnigfi0d-python-sqlite3-2.7.8/lib/python2.7/site-packages
/nix/store/rx7hxhmbr0lcx1m2c1llp7sbz17jdb3c-python-curses-2.7.8/lib/python2.7/site-packages
/nix/store/875cs378zh0iqvvxd2rhsvkh4b4y6s6b-python2.7-virtualenv-clone-0.2.4/lib/python2.7/site-packages
/nix/store/aywpgf1xys19lncj7lsanb98hn2j7id4-python2.7-virtualenvwrapper-4.3/lib/python2.7/site-packages
```

```
export | grep VIRTUAL
declare -x VIRTUAL
declare -x VIRTUALENVWRAPPER_HOOK_DIR="/home/jascha/.virtualenvs"
declare -x VIRTUALENVWRAPPER_PROJECT_FILENAME=".project"
declare -x VIRTUALENVWRAPPER_SCRIPT="bash"
declare -x VIRTUAL_ENV="/home/jascha/.virtualenvs/test"
```

Hmm... Do I need `pythonFull` or something like that? (its hardly documented)

@iElectric
