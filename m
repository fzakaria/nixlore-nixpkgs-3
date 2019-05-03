From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: latexindent broken due to missing perl modules
Date: Fri, 03 May 2019 10:55:40 +0000
Message-ID: <35537.c489058303@nixpkgs.nixlore.dev>
In-Reply-To: <35537@nixpkgs.nixlore.dev>
References: <35537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35537#issuecomment-489058303
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still getting this error on Darwin:

```
% nix-shell -p "texlive.combine { inherit (texlive) scheme-minimal latexindent; }"  --pure --run latexindent
unpacking 'https://github.com/NixOS/nixpkgs/archive/master.tar.gz'...
Can't locate Log/Log4perl.pm in @INC (you may need to install the Log::Log4perl module) (@INC contains: /nix/store/1vlg5aawkvj8pzczsifmgkfagplcgqr7-texlive-latexindent-3.5.3/scripts/latexindent /nix/store/abivgmli64w3fqfa2g7zgis5z8py0zic-texlive-combined-2018/share/texmf/scripts/texlive /nix/store/vnh2i0pampkxk3bffgiimx923n7i57gy-perl-5.28.2/lib/perl5/site_perl/5.28.2/darwin-2level /nix/store/vnh2i0pampkxk3bffgiimx923n7i57gy-perl-5.28.2/lib/perl5/site_perl/5.28.2 /nix/store/vnh2i0pampkxk3bffgiimx923n7i57gy-perl-5.28.2/lib/perl5/5.28.2/darwin-2level /nix/store/vnh2i0pampkxk3bffgiimx923n7i57gy-perl-5.28.2/lib/perl5/5.28.2) at /nix/store/1vlg5aawkvj8pzczsifmgkfagplcgqr7-texlive-latexindent-3.5.3/scripts/latexindent/LatexIndent/LogFile.pm line 22.
BEGIN failed--compilation aborted at /nix/store/1vlg5aawkvj8pzczsifmgkfagplcgqr7-texlive-latexindent-3.5.3/scripts/latexindent/LatexIndent/LogFile.pm line 22.
Compilation failed in require at /nix/store/1vlg5aawkvj8pzczsifmgkfagplcgqr7-texlive-latexindent-3.5.3/scripts/latexindent/LatexIndent/Document.pm line 25.
BEGIN failed--compilation aborted at /nix/store/1vlg5aawkvj8pzczsifmgkfagplcgqr7-texlive-latexindent-3.5.3/scripts/latexindent/LatexIndent/Document.pm line 25.
Compilation failed in require at /nix/store/1vlg5aawkvj8pzczsifmgkfagplcgqr7-texlive-latexindent-3.5.3/scripts/latexindent/latexindent.pl line 27.
BEGIN failed--compilation aborted at /nix/store/1vlg5aawkvj8pzczsifmgkfagplcgqr7-texlive-latexindent-3.5.3/scripts/latexindent/latexindent.pl line 27.
```

```
% nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.5.0, macOS 10.14.4`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(smaret): `"nixpkgs-19.03pre170546.0f43790d2ce"`
 - nixpkgs: `/nix/store/srwm63r67255vhnwpy0b1d9i9ba25q52-master.tar.gz`
```
