From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R: Sys.which function fails
Date: Sun, 07 Apr 2019 08:16:58 +0000
Message-ID: <58963.c480569371@nixpkgs.nixlore.dev>
In-Reply-To: <58963@nixpkgs.nixlore.dev>
References: <58963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58963#issuecomment-480569371
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this issue. `Sys.which()` works just fine for me (even if `which` is not in `$PATH`):

~~~ bash
$ nix-shell --pure -p R
nix-shell:~ $ type -pa which
nix-shell:~ $ type -pa R
/nix/store/s0hgph4sy28dybd4sf97z949bkdcdyh3-R-3.5.3/bin/R
nix-shell:~ $ Rscript --vanilla -e 'Sys.which("R")'
                                                          R 
"/nix/store/s0hgph4sy28dybd4sf97z949bkdcdyh3-R-3.5.3/bin/R" 
nix-shell:~ $ Rscript --vanilla -e 'Sys.which("sh")'
                                                                           sh 
"/nix/store/mcyvp1s45scjkkhyb1m16aqlsb8wr6hs-bash-interactive-4.4-p23/bin/sh" 
~~~~

That is using a current version of Nixpkgs `master` @ ca494bf6c3881124ced632f7b4072e8d1cee0bd3.
