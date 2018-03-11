From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix fallout from GCC 7
Date: Sun, 11 Mar 2018 00:59:52 +0000
Message-ID: <31747.c372080305@nixpkgs.nixlore.dev>
In-Reply-To: <31747@nixpkgs.nixlore.dev>
References: <31747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31747#issuecomment-372080305
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisecting lead me to ca8aa5dc877 (Use GCC 7 by default) and this issue.
gcc7 broke fcgiwrap by defaulting to `-Werror=implicit-fallthrough`, which trips on a false-positive during error handling.
It builds again after `NIX_CFLAGS_COMPILE = "-Werror=implicit-fallthrough=0";`. Should I PR this, or is there a better fix?
