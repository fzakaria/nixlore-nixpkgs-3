From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ewmh: init at 0.1.6
Date: Sat, 07 Apr 2018 09:58:25 +0000
Message-ID: <38532.c379458050@nixpkgs.nixlore.dev>
In-Reply-To: <38532@nixpkgs.nixlore.dev>
References: <38532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38532#issuecomment-379458050
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review. I've updated it with the necessary steps except for this:
> This is an application and should therefore be called directly from all-packages.nix, and not via python-packages.nix.

It's a library:
```
/nix/store/5w6by7hwyyck70bcn2qnwrwp9qgpjpfd-python2.7-ewmh-0.1.6
├── lib
│  └── python2.7
│     └── site-packages
│        ├── ewmh
│        │  ├── __init__.py
│        │  ├── __init__.pyc
│        │  ├── ewmh.py
│        │  └── ewmh.pyc
│        └── ewmh-0.1.6.dist-info
│           ├── DESCRIPTION.rst
│           ├── INSTALLER
│           ├── METADATA
│           ├── metadata.json
│           ├── RECORD
│           ├── top_level.txt
│           └── WHEEL
└── nix-support
   └── propagated-build-inputs
```

Could you review it again? @FRidh
