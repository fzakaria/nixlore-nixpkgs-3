From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Perl requirement for ddclient
Date: Mon, 25 Nov 2013 00:05:23 +0000
Message-ID: <1275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1275
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like only the FreeDNS protocol needs it.
Around line 1217 from ddclient script
``` HOST:
1212     foreach my $h (keys %config) {
1213     my $proto;
1214     $proto = $config{$h}{'protocol'};
1215     $proto = opt('protocol')          if !defined($proto);
1216 
1217     load_sha1_support() if ($proto eq "freedns");
1218 
1219     if (!exists($services{$proto})) {
1220         warning("skipping host: %s: unrecognized protocol '%s'", $h, $proto);
1221         delete $config{$h};
```
and the actual requirement:
```
######################################################################
1778 ## load_sha1_support
1779 ######################################################################
1780 sub load_sha1_support {
1781     my $sha1_loaded = eval {require Digest::SHA1};
1782     unless ($sha1_loaded) {
1783         fatal(<<"EOM");
1784 Error loading the Perl module Digest::SHA1 needed for freedns update.
1785 On Debian, the package libdigest-sha1-perl must be installed.
1786 EOM
1787     }
1788     import  Digest::SHA1 (qw/sha1_hex/);
1789 }
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1275
base-commit: 475b25790a07a1dbb0bdd677ec20ea8fc22390ff
