From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: add missing perl dependencies for latexindent
Date: Mon, 13 May 2019 15:02:23 +0000
Message-ID: <59537.c491859817@nixpkgs.nixlore.dev>
In-Reply-To: <59537@nixpkgs.nixlore.dev>
References: <59537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59537#issuecomment-491859817
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason applying 986fcbc6480ce7a9dbb88a58f113580fcab4011a doesn't fix the issue, I still get the same error on macOS:
```
# nix-shell -p "texlive.combine { inherit (texlive) scheme-minimal latexindent; }" --pure --run latexindent
/nix/store/3xz409mpls1cm5yg768zwcwdnkhbx27h-perl5.28.2-texlive-latexindent-3.5.3/bin/latexindent: line 20: use: command not found
/nix/store/3xz409mpls1cm5yg768zwcwdnkhbx27h-perl5.28.2-texlive-latexindent-3.5.3/bin/latexindent: line 21: use: command not found
/nix/store/3xz409mpls1cm5yg768zwcwdnkhbx27h-perl5.28.2-texlive-latexindent-3.5.3/bin/latexindent: line 22: use: command not found
/nix/store/3xz409mpls1cm5yg768zwcwdnkhbx27h-perl5.28.2-texlive-latexindent-3.5.3/bin/latexindent: line 23: use: command not found
/nix/store/3xz409mpls1cm5yg768zwcwdnkhbx27h-perl5.28.2-texlive-latexindent-3.5.3/bin/latexindent: line 26: use: command not found
/nix/store/3xz409mpls1cm5yg768zwcwdnkhbx27h-perl5.28.2-texlive-latexindent-3.5.3/bin/latexindent: line 27: use: command not found
/nix/store/3xz409mpls1cm5yg768zwcwdnkhbx27h-perl5.28.2-texlive-latexindent-3.5.3/bin/latexindent: line 30: syntax error near unexpected token `('
/nix/store/3xz409mpls1cm5yg768zwcwdnkhbx27h-perl5.28.2-texlive-latexindent-3.5.3/bin/latexindent: line 30: `my %switches = (readLocalSettings=>0);'
```
Even though the shebang is much shorter now:
```
# head /nix/store/3xz409mpls1cm5yg768zwcwdnkhbx27h-perl5.28.2-texlive-latexindent-3.5.3/bin/latexindent
#!/nix/store/vk301av7nr86gpql9hpxcw4j9nbr9vms-perl-5.28.2-env/bin/perl -I/nix/store/65h67v6ilwvjp8xqrr73q0yhw4rdhpaa-perl-5.28.2/lib/perl5/site_perl -I/nix/store/vk301av7nr86gpql9hpxcw4j9nbr9vms-perl-5.28.2-env/lib/perl5/site_perl -I/nix/store/65h67v6ilwvjp8xqrr73q0yhw4rdhpaa-perl-5.28.2/lib/perl5/site_perl -I/nix/store/vk301av7nr86gpql9hpxcw4j9nbr9vms-perl-5.28.2-env/lib/perl5/site_perl -I/nix/store/65h67v6ilwvjp8xqrr73q0yhw4rdhpaa-perl-5.28.2/lib/perl5/site_perl -I/nix/store/vk301av7nr86gpql9hpxcw4j9nbr9vms-perl-5.28.2-env/lib/perl5/site_perl -I/nix/store/3xz409mpls1cm5yg768zwcwdnkhbx27h-perl5.28.2-texlive-latexindent-3.5.3/lib/perl5/site_perl
#   latexindent.pl, version 3.5.3, 2018-10-13
#
#       This program is free software: you can redistribute it and/or modify
#       it under the terms of the GNU General Public License as published by
#       the Free Software Foundation, either version 3 of the License, or
#       (at your option) any later version.
#
#       This program is distributed in the hope that it will be useful,
#       but WITHOUT ANY WARRANTY; without even the implied warranty of
```
