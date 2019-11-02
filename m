From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esptool: 2.7 -> 2.8
Date: Sat, 02 Nov 2019 07:16:30 +0000
Message-ID: <72492.c549018300@nixpkgs.nixlore.dev>
In-Reply-To: <72492@nixpkgs.nixlore.dev>
References: <72492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72492#issuecomment-549018300
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

espefuse.py tries to import our wrapped `esptool`, which fails due being wrapped.
```
$ espefuse.py
Traceback (most recent call last):
  File "/nix/store/5y2fc4ii19wpmykibcadlfzavdhnz71y-esptool-2.8/bin/.espefuse.py-wrapped", line 22, in <module>
    import esptool
  File "/nix/store/5y2fc4ii19wpmykibcadlfzavdhnz71y-esptool-2.8/bin/esptool.py", line 2
    export PATH='/nix/store/zdh16dcvjw99ybam59zd2ijb6bx138j0-python3-3.7.5/bin:/nix/store/5y2fc4ii19wpmykibcadlfzavdhnz71y-esptool-2.8/bin:/nix/store/2w9f7hqjnkv6xw63p3jvjr5z6m12d0w5-python3.7-pyserial-3.4/bin'${PATH:+':'}$PATH
              ^
SyntaxError: invalid syntax
```
