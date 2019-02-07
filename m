From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson does not detect boost correctly
Date: Thu, 07 Feb 2019 19:26:19 +0000
Message-ID: <55409.c461562925@nixpkgs.nixlore.dev>
In-Reply-To: <55409@nixpkgs.nixlore.dev>
References: <55409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55409#issuecomment-461562925
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Essentially, `meson` tries to run:
```
clang++ /var/path/to/testfile.cpp -pipe -o /var/path/to/output.exe -O0 -fpermissive -lboost_system-mt -Wl,-undefined,dynamic_lookup
```
to detect the library.

The `-mt` part is added to `-lboost_system` because it believes it will find the multi-threaded version of the library with said suffix. The way nix packages things, AFAICT, suffixes are not used.
cf. https://github.com/NixOS/nixpkgs/issues/784 

So a potential fix would be to patch the Python code so that it does not add the `-mt` suffix for nix. I will experiment and report.
