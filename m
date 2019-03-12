From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.python-jsonrpc-server: 0.0.2 -> 0.1.2
Date: Tue, 12 Mar 2019 15:34:50 +0000
Message-ID: <54684.c472051399@nixpkgs.nixlore.dev>
In-Reply-To: <54684@nixpkgs.nixlore.dev>
References: <54684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54684#issuecomment-472051399
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested this locally in order to build `python-language-server-0.25.0`, which failed.
`python-language-server-0.25.0` complains that it requires `python-jsonrpc-server>=0.1.0`.

`python-jsonrpc-server` seems to be using `warner/python-versioneer` which seems to try creating the version from git-information at build-time. (which ofc does not work due to the way we clone the repos)

after adding a patch to `setup.py` for test-purposes it works:
```
  postPatch = ''
    sed -i 's/version=versioneer.get_version(),/version="${version}",/g' setup.py
  '';
```
