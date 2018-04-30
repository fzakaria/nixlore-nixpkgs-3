From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idris executables do not run
Date: Mon, 30 Apr 2018 14:51:56 +0000
Message-ID: <39655.c385422552@nixpkgs.nixlore.dev>
In-Reply-To: <39655@nixpkgs.nixlore.dev>
References: <39655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39655#issuecomment-385422552
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, your example compiles and -- I think-- executes fine. Although there is no output.

Using the "hello world" example from [1] seems to work, and prints the expected greeting :).

I suspect various "impurities" in your environment-- such as idris finding and using toolchain bits from your system.

1) Try running from within a nix-shell (`nix-shell -p idris`)
2) Check your LD_LIBRARY_PATH
3) .. dunno.  But at least it seems to work for me at least, so there's some hope yet :).

[1] http://docs.idris-lang.org/en/latest/tutorial/starting.html
