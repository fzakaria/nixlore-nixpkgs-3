From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does `gcc` from `gcc-wrapper-7.4.0` not accept `-no-pie`? (darwin)
Date: Thu, 21 Feb 2019 01:28:22 +0000
Message-ID: <55006.c465824278@nixpkgs.nixlore.dev>
In-Reply-To: <55006@nixpkgs.nixlore.dev>
References: <55006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55006#issuecomment-465824278
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this work on regular gcc? The macOS linker calls it ```-no_pie```. I think you need to pass it as a linker flag like this:

```
gcc -fno-PIE -Wl,-no_pie
```
