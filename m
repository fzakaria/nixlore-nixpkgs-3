From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rootbrowse in ROOT package cannot launch properly on macOS
Date: Thu, 26 Dec 2019 08:35:40 +0000
Message-ID: <76524.c569012419@nixpkgs.nixlore.dev>
In-Reply-To: <76524@nixpkgs.nixlore.dev>
References: <76524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76524#issuecomment-569012419
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is worth noting that if I manually source the supplied `thisroot.sh`, `rootbrowse` can run without problem, and I can import `ROOT` in a Python 3 interpreter.

I think a (not the) reasonable approach would be:
1. Make `rootbrowse` globally usable, since it really is an utility
2. Keep the Python `ROOT` moduel as-is (not available unless `thisroot.sh` explicitly sourced by user)

Arch linux takes the approach above, and they copy the `cmdLineUtils` module to global Python library path. But I'm not sure on how to do this sanely in nix.

For example, in my overlay, I have Python defined as:
```nix
  python3-base-dev = super.python3.withPackages (ps: with ps;
    [
      pynvim
      jedi
      flake8
      pylint
    ]
  );
```

But I don't know how to include `cmdLineUtils`---a Python library provided by `root` package---globally.
