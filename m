From: "anton-trunov" <anton-trunov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocaml4.06.1-re2-0.11.0 installation fails on macOS
Date: Tue, 26 Mar 2019 04:00:47 +0000
Message-ID: <58178.c476466646@nixpkgs.nixlore.dev>
In-Reply-To: <58178@nixpkgs.nixlore.dev>
References: <58178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58178#issuecomment-476466646
X-GitHub-Login: anton-trunov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cc` wouldn't work because we have some `.cpp` files to build and `cc` does not know (at least on macOS) how to link to C++'s stdlib. But `c++` works when I change [this line](https://github.com/janestreet/re2/blob/42aa3bafd49fc228ae48a58793cfc7e50882712f/src/re2_c/jbuild#L26).
