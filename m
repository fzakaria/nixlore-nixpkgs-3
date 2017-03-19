From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: We have a ton of Erlang interpreters and even more top-level attributes for them
Date: Sun, 19 Mar 2017 03:24:59 +0000
Message-ID: <24047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24047
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`development/interpreters/erlang` contains the following:

* R14
* R16
* R16B02-8-basho
* R17
* R18
* R19

And `all-packages.nix` contains the following attributes calling out to those files:

* erlangR16
* erlangR16_odbc
* erlang_basho_R16B02
* erlang_basho_R16B02_odbc
* erlangR17
* erlangR17_odbc
* erlangR17_javac
* erlangR17_odbc_javac
* erlangR18
* erlangR18_odbc
* erlangR18_javac
* erlangR18_odbc_javac
* erlangR19
* erlangR19_odbc
* erlangR19_javac
* erlangR19_odbc_javac
* erlang
* erlang_odbc
* erlang_javac
* erlang_odbc_javac

Passing in various attributes. Do we really need all of those? I'm upgrading the Darwin stdenv to LLVM 4.0 and Clang is fairly strict so I need to patch Erlang, and I'm balking at having to patch all of these separately. R14 even appears to be unreferenced.

Not saying they should all necessarily be deleted, but I want them to be deliberately kept around rather than nixpkgs accreting all sorts of versions of things. Across nixpkgs we generally try to not keep around older versions of tools and libraries unless it's very common to depend on older versions of them, mostly because it's a maintenance nightmare to keep a ton of versions lying around (like what I'm running into now).

cc all maintainers of the various expressions: @the-kenny @mdaiter @sjmackenzie @couchemar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24047
