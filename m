From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] mariadb: add v10.3.8
Date: Thu, 02 Aug 2018 08:58:25 +0000
Message-ID: <44241.c409856893@nixpkgs.nixlore.dev>
In-Reply-To: <44241@nixpkgs.nixlore.dev>
References: <44241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44241#issuecomment-409856893
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji there are major differences between 10.2 and 10.3, therefore just bumping version makes client build fail. I can redo this PR.

```
builder for '/nix/store/5073nws50rfxbjhv0ma4vch2dvsindzg-mariadb-client-10.3.8.drv' failed with exit code 2; last 10 log lines:
  [ 40%] Building C object strings/CMakeFiles/strings.dir/strxnmov.c.o
  [ 41%] Building C object strings/CMakeFiles/strings.dir/xml.c.o
  [ 41%] Building C object strings/CMakeFiles/strings.dir/strmov_overlapp.c.o
  [ 41%] Building C object strings/CMakeFiles/strings.dir/my_strchr.c.o
  [ 41%] Building C object strings/CMakeFiles/strings.dir/strcont.c.o
  [ 41%] Building C object strings/CMakeFiles/strings.dir/strappend.c.o
  [ 42%] Building C object strings/CMakeFiles/strings.dir/json_lib.c.o
  [ 42%] Linking C static library libstrings.a
  [ 42%] Built target strings
  make: *** [Makefile:163: all] Error 2
```
