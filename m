From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can one control the encoding used by writeText ?
Date: Wed, 02 May 2018 22:11:07 +0000
Message-ID: <39847.c386137442@nixpkgs.nixlore.dev>
In-Reply-To: <39847@nixpkgs.nixlore.dev>
References: <39847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39847#issuecomment-386137442
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean that I can just write this in a .nix file and save it in vim with UTF-8 encoding (which is the default):
````
with import <nixpkgs> {}; writeText "foo" "äöä €"
````
So it looks like this on the disk:
````
$ hexdump -C test.nix
00000000  77 69 74 68 20 69 6d 70  6f 72 74 20 3c 6e 69 78  |with import <nix|
00000010  70 6b 67 73 3e 20 7b 7d  3b 20 77 72 69 74 65 54  |pkgs> {}; writeT|
00000020  65 78 74 20 22 66 6f 6f  22 20 22 c3 a4 c3 b6 c3  |ext "foo" ".....|
00000030  a4 20 e2 82 ac 22 0a                              |. ...".|
````
and building that with `nix-build test.nix` results in:
````
$ cat result
äöä €

$ hexdump -C 
00000000  c3 a4 c3 b6 c3 a4 20 e2  82 ac                    |...... ...|
````

No configuration necessary.
