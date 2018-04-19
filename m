From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zeal-0.5.0 linked against missing libQt5Core.so.5
Date: Thu, 19 Apr 2018 11:35:51 +0000
Message-ID: <35031.c382702819@nixpkgs.nixlore.dev>
In-Reply-To: <35031@nixpkgs.nixlore.dev>
References: <35031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35031#issuecomment-382702819
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still doesn't work for me on an openSUSE machine:
``` 
nix run -f channel:nixos-unstable zeal -c zeal
zeal: error while loading shared libraries: libQt5Core.so.5: cannot open shared object file: No such file or directory
```
Some libraries incorrectly link to system:
```
libQt5Core.so.5 => /usr/lib64/libQt5Core.so.5 (0x00007f8034f99000
libicui18n.so.53.1 => /usr/lib64/libicui18n.so.53.1 (0x00007f802bf6a000)
libicuuc.so.53.1 => /usr/lib64/libicuuc.so.53.1 (0x00007f802bbe7000)
libpcre16.so.0 => /usr/lib64/libpcre16.so.0 (0x00007f802b981000)
libicudata.so.53.1 => /usr/lib64/libicudata.so.53.1 (0x00007f8027987000)
```
