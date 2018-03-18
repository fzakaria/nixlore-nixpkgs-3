From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tkinter: fix darwin build
Date: Sun, 18 Mar 2018 13:26:35 +0000
Message-ID: <37141.c373999025@nixpkgs.nixlore.dev>
In-Reply-To: <37141@nixpkgs.nixlore.dev>
References: <37141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37141#issuecomment-373999025
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For more clarity:

```
  # Tkinter/tkinter is part of the Python standard library.
  # The Python interpreters in Nixpkgs come without tkinter by default.
  # To make the module available, we make it available as any other
  # Python package.
  tkinter = let
    py = python.override{x11Support=true;};
  in buildPythonPackage rec {

...

    meta = py.meta // {
      platforms = platforms.linux;
    };
  };
```
