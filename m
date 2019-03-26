From: "anton-trunov" <anton-trunov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocaml4.06.1-re2-0.11.0 installation fails on macOS
Date: Tue, 26 Mar 2019 07:26:03 +0000
Message-ID: <58178.c476505508@nixpkgs.nixlore.dev>
In-Reply-To: <58178@nixpkgs.nixlore.dev>
References: <58178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58178#issuecomment-476505508
X-GitHub-Login: anton-trunov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked:
```shell
$ which g++
/Users/anton/.nix-profile/bin/g++
```

Probably `bash` invoked by Dune [here](https://github.com/janestreet/re2/blob/42aa3bafd49fc228ae48a58793cfc7e50882712f/src/re2_c/jbuild#L24) doesn't get that path.
