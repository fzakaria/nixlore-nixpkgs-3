From: "Snarpix" <Snarpix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python virtualenv not working because of sys.prefix mismatch
Date: Fri, 06 Jun 2025 09:26:17 +0000
Message-ID: <66366.c2948642784@nixpkgs.nixlore.dev>
In-Reply-To: <66366@nixpkgs.nixlore.dev>
References: <66366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66366#issuecomment-2948642784
X-GitHub-Login: Snarpix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So what is the current workaround for this issue?
According to [python docs](https://docs.python.org/3/library/venv.html),  sys.prefix != sys.base_prefix is the way to check for python venv.
And when I run  `python -c "import sys; print(sys.prefix != sys.base_prefix)"` I get True on a system with python installed via home manager:
```
home.packages = with pkgs; [
    (python3.withPackages (python-pkgs: [
      python-pkgs.virtualenv
    ]))
];
```
I am trying to run vscode ESP-IDF extension on nixos, and the extension checks for venv like it's told to by docs, so I can't blame the extension=)

To be more precise:
➜  ~ nix-shell --pure -p python3 --run 'python3 -c "import sys; print(sys.prefix != sys.base_prefix);"'           
False
➜  ~ nix-shell --pure -p 'python3.withPackages(p: [])' --run 'python3 -c "import sys; print(sys.prefix != sys.base_prefix);"'
True
