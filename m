From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lumo: init
Date: Sun, 15 Apr 2018 19:28:20 +0000
Message-ID: <33691.c381431585@nixpkgs.nixlore.dev>
In-Reply-To: <33691@nixpkgs.nixlore.dev>
References: <33691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33691#issuecomment-381431585
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking out loud: I explicily replaced the path to libstdc++.so.6 (which ldd did not found) and changed the intepreted like was in the PR. It's becoming clear that we are dealing with stripped binary, there's to some, some part is ELF and other part is dynamic, meaning the binary looses its runtime dependencies declerations, so we just have to provide them, guessing we need to provide the same libs as nodejs needs. But that's not my problem at hand tough it will be. The segfault I'm currently receiving idicates that part of the binary was compiled useing really old glibc
```
readelf -sW /nix/store/b891mhri338df0dbpnfxs09jhcq5ir1p-lumo-1.8.0/bin/lumo | grep strchr
   146: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND strchr@GLIBC_2.2.5 (4)
 23803: 0000000001468c20   268 FUNC    GLOBAL DEFAULT   13 u_strchr_60
 28829: 00000000014692b0    94 FUNC    GLOBAL DEFAULT   13 u_strchr32_60
 21409: 0000000001468c20   268 FUNC    GLOBAL DEFAULT   13 u_strchr_60
 30744: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND strchr@@GLIBC_2.2.5
 39405: 00000000014692b0    94 FUNC    GLOBAL DEFAULT   13 u_strchr32_60
```
This undefined `strchr` function seems to be problematic, similar problem has been reported
https://gcc.gnu.org/bugzilla/show_bug.cgi?id=43556
where difference in gcc versions can matter for segfaults.

investigateing further...
