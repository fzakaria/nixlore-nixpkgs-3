From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Sun, 14 Jul 2019 19:12:07 +0000
Message-ID: <64319.c511227762@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#issuecomment-511227762
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thomasjm There is a workaround to make this work:
```
    postInstall = ''
      mkdir -p $out/lib/clang
      ln -s ${clangClingPatched}/lib/clang/5.0.0 $out/lib/clang/5.0.0
    '';
```
~~Strangely enough, the resulting build now does *not* require the `-idirafter ${glibc.dev}/include` hack.~~ **edit:** investigation with strace showed that in absence of the hack it picked up an impure path "/usr/lib/gcc/x86_64-redhat-linux/4.4.7/../../../../include/c++/4.4.7" from my system.
