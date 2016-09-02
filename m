From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: biber isn't packaged in texlive (-new)
Date: Fri, 02 Sep 2016 07:11:43 +0000
Message-ID: <10926.c244300547@nixpkgs.nixlore.dev>
In-Reply-To: <10926@nixpkgs.nixlore.dev>
References: <10926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10926#issuecomment-244300547
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -p biber` gives a working `biber` command.  However, the `biber` and the latex `biblatex` packages need to have precisely corresponding versions, see the table here: https://sourceforge.net/projects/biblatex-biber/files/biblatex-biber/current/documentation/biber.pdf/download

Right now we have biber 2.5 and biblatex 2.9a, which are apparently not compatible:

```
± biber hg.bcf
INFO - This is Biber 2.5
INFO - Logfile is 'hg.blg'
INFO - Reading 'hg.bcf'
Use of uninitialized value $bltxversion in concatenation (.) or string at /nix/store/vdgvbdwax4izpsf91hsf4z07flc80wlq-perl-biber-2.5/lib/perl5/site_perl/5.22.2/Biber.pm line 415.
ERROR - Error: Found biblatex control file version 3.0, expected version 3.1.
This means that your biber (2.5) and biblatex () versions are incompatible.
See compat matrix in biblatex or biber PDF documentation.
INFO - ERRORS: 1
```
