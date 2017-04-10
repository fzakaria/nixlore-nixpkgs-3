From: "janchochol" <janchochol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: booting nixos 17.03 image on i686 laptop MSI wind u100 causes segmentation fault in activate
Date: Mon, 10 Apr 2017 08:25:28 +0000
Message-ID: <23177.c292882293@nixpkgs.nixlore.dev>
In-Reply-To: <23177@nixpkgs.nixlore.dev>
References: <23177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23177#issuecomment-292882293
X-GitHub-Login: janchochol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some examples of Perl misbehavior:
```
[root@router:~]# /nix/store/ribvhhj67xvwq6b311ywp7iygx4269cy-perl-5.22.2/bin/perl -w -e 'use utf8; use strict;'

[root@router:~]# /nix/store/ribvhhj67xvwq6b311ywp7iygx4269cy-perl-5.22.2/bin/perl -w -I/nix/store/i9vz0m0zw48q8pqafni87ldyjm79xjm5-perl-WWW-Curl-4.17 -e 'use utf8; use strict;'
Segmentation fault

[root@router:~]# /nix/store/ribvhhj67xvwq6b311ywp7iygx4269cy-perl-5.22.2/bin/perl -w -I/nix/store/i9vz0m0zw48q8pqafni87ldyjm79xjm5-perl-WWW-Curl-4.17/lib/perl5/site_per -e 'use utf8; use strict;'
No package name allowed for variable $VERSION in "our" at /nix/store/ribvhhj67xvwq6b311ywp7iygx4269cy-perl-5.22.2/lib/perl5/5.22.2/utf8.pm line 5, near "our $VERSION "
Compilation failed in require at -e line 1.
BEGIN failed--compilation aborted at -e line 1.

[root@router:~]# /nix/store/ribvhhj67xvwq6b311ywp7iygx4269cy-perl-5.22.2/bin/perl -w -I/nix/store/i9vz0m0zw48q8pqafni87ldyjm79xjm5-perl-WWW-Curl-4.17/lib/perl5/site_perl -e 'use utf8; use strict;'
Invalid \0 character in pathname for open: /dev/null\0.
Can't open /dev/null: No such file or directory

```
