From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Buildbot is broken
Date: Mon, 20 Jul 2015 20:27:53 +0000
Message-ID: <8909.c123023221@nixpkgs.nixlore.dev>
In-Reply-To: <8909@nixpkgs.nixlore.dev>
References: <8909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8909#issuecomment-123023221
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm, our sqlalchemy-0.7.10 seems to really contain .11 version, as seen in the above error message and here:

```
$ nix-build -A pythonPackages.sqlalchemy
/nix/store/kdd76a90v4wk3qc3y98k7xpbp2ji3k15-python2.7-SQLAlchemy-0.7.10

bfo@talisa ~/nixpkgs [git:master]
$ tree -L 4 /nix/store/kdd76a90v4wk3qc3y98k7xpbp2ji3k15-python2.7-SQLAlchemy-0.7.10
/nix/store/kdd76a90v4wk3qc3y98k7xpbp2ji3k15-python2.7-SQLAlchemy-0.7.10
├── lib
│   └── python2.7
│       └── site-packages
│           ├── python2.7-SQLAlchemy-0.7.10-nix-python-propagated-native-build-inputs.pth
│           ├── sqlalchemy
│           └── SQLAlchemy-0.7.11-py2.7.egg-info
└── nix-support
    └── propagated-native-build-inputs
```
