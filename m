From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: munin-cron: cron job broken on unstable (16.03)
Date: Thu, 17 Mar 2016 20:08:38 +0000
Message-ID: <13999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13999
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/cc @domenkozar 
## Basic info

To make sure that we are on the same page:
- Kernel: Linux 4.4.4 #1-NixOS SMP Thu Mar 3 23:10:04 UTC 2016 x86_64 GNU/Linux
- System: 16.09pre78286.0bf8a1a (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre78286.0bf8a1a
## Describe your issue here

I noticed that munin graphs stopped updating, once I upgraded to 16.03 beta. Journal logs

```
/nix/store/89i78qyjfw1syjyzx7d11hfjxzxmh2qr-cron-4.1/bin/cron[10043]: (munin) CMD (/nix/store/fk184xpbcjnksal1k5ls2r4rlan5fri0-munin-2.0.25/bin/munin-cron --config /nix/store/jd2z8s4cvc45hsl445n0g3wb5zb5l02f-munin.conf)
/nix/store/89i78qyjfw1syjyzx7d11hfjxzxmh2qr-cron-4.1/bin/cron[10042]: (munin) MAIL (mailed 6145 bytes of output but got status 0x0001
```

Also running the cron job manually gives an error

```
$ /nix/store/fk184xpbcjnksal1k5ls2r4rlan5fri0-munin-2.0.25/bin/munin-cron --config /nix/store/jd2z8s4cvc45hsl445n0g3wb5zb5l02f-munin.conf
Can't locate RRDs.pm in @INC (you may need to install the RRDs module) (@INC contains: /nix/store/fk184xpbcjnksal1k5ls2r4rlan5fri0-munin-2.0.25/lib/perl5/site_perl /nix/store/nwz4va7lic6fj8b7nn7z4y8jfj0mh753-rrdtool-1.5.5/lib/perl /nix/store/v72in8qha77c49pfplj5yj52my6q5j22-perl-Log-Log4perl-1.46/lib/perl5/site_perl/5.20.3/x86_64-linux-thread-multi /nix/store/v72in8qha77c49pfplj5yj52my6q5j22-perl-Log-Log4perl-1.46/lib/perl5/site_perl/5.20.3 /nix/store/v72in8qha77c49pfplj5yj52my6q5j22-perl-Log-Log4perl-1.46/lib/perl5/site_perl /nix/store/n59p5dk3awf39nid2x9hwk84hb2l9iki-perl-IO-Socket-INET6-2.72/lib/perl5/site_perl/5.20.3/x86_64-linux-thread-multi /nix/store/n59p5dk3awf39nid2x9hwk84hb2l9iki-perl-IO-Socket-INET6-2.72/lib/perl5/site_perl/5.20.3 /nix/store/n59p5dk3awf39nid2x9hwk84hb2l9iki-perl-IO-Socket-INET6-2.72/lib/perl5/site_perl /nix/store/vdgijxjfpj0ya0vy1hfv8f265z9srn88-perl-Socket6-0.25/lib/perl5/site_perl/5.20.3/x86_64-linux-thread-multi /nix/store/vdgijxjfpj0ya0vy1hfv8f265z9srn88-perl-Socket6-0.25/lib/perl5/site_perl/5.20.3 /nix/store/vdgijxjfpj0ya0vy1hfv8f265z9srn88-perl-Socket6-0.25/lib/perl5/site_perl /nix/store/cxvb9a9gc343yl4psah9sr60400apd1q-perl-URI-1.71/lib/perl5/site_perl/5.20.3/x86_64-linux-thread-multi /nix/store/cxvb9a9gc343yl4psah9sr60400apd1q-perl-URI-1.71/lib/perl5/site_perl/5.20.3 /nix/store/cxvb9a9gc343yl4psah9sr60400apd1q-perl-URI-1.71/lib/perl5/site_perl /nix/store/sq3pw63qbr7qgzdaxg3ykrgznpd3xgaj-perl-DB_File-1.831/lib/perl5/site_perl/5.20.3/x86_64-linux-thread-multi /nix/store/sq3pw63qbr7qgzdaxg3ykrgznpd3xgaj-perl-DB_File-1.831/lib/perl5/site_perl/5.20.3 /nix/store/sq3pw63qbr7qgzdaxg3ykrgznpd3xgaj-perl-DB_File-1.831/lib/perl5/site_perl /nix/store/kjzyxg5hjiwdz1h72ck9v39vwra1vwjn-perl-Date-Manip-6.51/lib/perl5/site_perl/5.20.3/x86_64-linux-thread-multi /nix/store/kjzyxg5hjiwdz1h72ck9v39vwra1vwjn-perl-Date-Manip-6.51/lib/perl5/site_perl/5.20.3 /nix/store/kjzyxg5hjiwdz1h72ck9v39vwra1vwjn-perl-Date-Manip-6.51/lib/perl5/site_perl /nix/store/myg1ifgvg694h8x8y0a8wxrhl9pi5jda-perl-HTML-Template-2.95/lib/perl5/site_perl/5.20.3/x86_64-linux-thread-multi /nix/store/myg1ifgvg694h8x8y0a8wxrhl9pi5jda-perl-HTML-Template-2.95/lib/perl5/site_perl/5.20.3 /nix/store/myg1ifgvg694h8x8y0a8wxrhl9pi5jda-perl-HTML-Template-2.95/lib/perl5/site_perl /nix/store/nxv87dkc67bhgdrv2z6n6ar76sjx7g8r-perl-File-Copy-Recursive-0.38/lib/perl5/site_perl/5.20.3/x86_64-linux-thread-multi /nix/store/nxv87dkc67bhgdrv2z6n6ar76sjx7g8r-perl-File-Copy-Recursive-0.38/lib/perl5/site_perl/5.20.3 /nix/store/nxv87dkc67bhgdrv2z6n6ar76sjx7g8r-perl-File-Copy-Recursive-0.38/lib/perl5/site_perl /nix/store/qr9sc7gkfpgxlqfifcsmnp8si9g2kpmv-perl-FCGI-0.74/lib/perl5/site_perl/5.20.3/x86_64-linux-thread-multi /nix/store/qr9sc7gkfpgxlqfifcsmnp8si9g2kpmv-perl-FCGI-0.74/lib/perl5/site_perl/5.20.3 /nix/store/qr9sc7gkfpgxlqfifcsmnp8si9g2kpmv-perl-FCGI-0.74/lib/perl5/site_perl /nix/store/fx2j2c4xqs1gc3vbz5iv5yc8ldiijrll-perl-Net-CIDR-0.17/lib/perl5/site_perl/5.20.3/x86_64-linux-thread-multi /nix/store/fx2j2c4xqs1gc3vbz5iv5yc8ldiijrll-perl-Net-CIDR-0.17/lib/perl5/site_perl/5.20.3 /nix/store/fx2j2c4xqs1gc3vbz5iv5yc8ldiijrll-perl-Net-CIDR-0.17/lib/perl5/site_perl /nix/store/1gg8adfa0192rp12bszsjdvqy37hk2ig-perl-Net-SNMP-6.0.1/lib/perl5/site_perl/5.20.3/x86_64-linux-thread-multi /nix/store/1gg8adfa0192rp12bszsjdvqy37hk2ig-perl-Net-SNMP-6.0.1/lib/perl5/site_perl/5.20.3 /nix/store/1gg8adfa0192rp12bszsjdvqy37hk2ig-perl-Net-SNMP-6.0.1/lib/perl5/site_perl /nix/store/m112ksllgix60f0kqlk0klb8bb6z9107-perl-Net-Server-2.007/lib/perl5/site_perl/5.20.3/x86_64-linux-thread-multi /nix/store/m112ksllgix60f0kqlk0klb8bb6z9107-perl-Net-Server-2.007/lib/perl5/site_perl/5.20.3 /nix/store/m112ksllgix60f0kqlk0klb8bb6z9107-perl-Net-Server-2.007/lib/perl5/site_perl /nix/store/6kg2vwwl75v682x477nqlqjm5m5yck3m-perl-List-MoreUtils-0.33/lib/perl5/site_perl/5.20.3/x86_64-linux-thread-multi /nix/store/6kg2vwwl75v682x477nqlqjm5m5yck3m-perl-List-MoreUtils-0.33/lib/perl5/site_perl/5.20.3 /nix/store/6kg2vwwl75v682x477nqlqjm5m5yck3m-perl-List-MoreUtils-0.33/lib/perl5/site_perl /nix/store/663hd1w31h04lcifky9cqyinxpr16l7a-perl-Time-HiRes-1.9726/lib/perl5/site_perl/5.20.3/x86_64-linux-thread-multi /nix/store/663hd1w31h04lcifky9cqyinxpr16l7a-perl-Time-HiRes-1.9726/lib/perl5/site_perl/5.20.3 /nix/store/663hd1w31h04lcifky9cqyinxpr16l7a-perl-Time-HiRes-1.9726/lib/perl5/site_perl /nix/store/mjwss8s13az383v6nrdqh4b8rwfm3b1z-perl-DBD-Pg-3.5.3/lib/perl5/site_perl/5.20.3/x86_64-linux-thread-multi /nix/store/mjwss8s13az383v6nrdqh4b8rwfm3b1z-perl-DBD-Pg-3.5.3/lib/perl5/site_perl/5.20.3 /nix/store/mjwss8s13az383v6nrdqh4b8rwfm3b1z-perl-DBD-Pg-3.5.3/lib/perl5/site_perl /nix/store/v733jbvqczf5w4kghbcnxygrlb6bw7ih-perl-LWP-UserAgent-6.05/lib/perl5/site_perl/5.20.3/x86_64-linux-thread-multi /nix/store/v733jbvqczf5w4kghbcnxygrlb6bw7ih-perl-LWP-UserAgent-6.05/lib/perl5/site_perl/5.20.3 /nix/store/v733jbvqczf5w4kghbcnxygrlb6bw7ih-perl-LWP-UserAgent-6.05/lib/perl5/site_perl /nix/store/79mdd0cybnxl64dzfkyaixkp3viw7z06-perl-5.20.3/lib/perl5/site_perl/5.20.3/x86_64-linux-thread-multi /nix/store/79mdd0cybnxl64dzfkyaixkp3viw7z06-perl-5.20.3/lib/perl5/site_perl/5.20.3 /nix/store/79mdd0cybnxl64dzfkyaixkp3viw7z06-perl-5.20.3/lib/perl5/5.20.3/x86_64-linux-thread-multi /nix/store/79mdd0cybnxl64dzfkyaixkp3viw7z06-perl-5.20.3/lib/perl5/5.20.3 .) at /nix/store/fk184xpbcjnksal1k5ls2r4rlan5fri0-munin-2.0.25/lib/perl5/site_perl/Munin/Master/UpdateWorker.pm line 19.
BEGIN failed--compilation aborted at /nix/store/fk184xpbcjnksal1k5ls2r4rlan5fri0-munin-2.0.25/lib/perl5/site_perl/Munin/Master/UpdateWorker.pm line 19.
Compilation failed in require at /nix/store/fk184xpbcjnksal1k5ls2r4rlan5fri0-munin-2.0.25/lib/perl5/site_perl/Munin/Master/Update.pm line 17.
BEGIN failed--compilation aborted at /nix/store/fk184xpbcjnksal1k5ls2r4rlan5fri0-munin-2.0.25/lib/perl5/site_perl/Munin/Master/Update.pm line 17.
Compilation failed in require at /nix/store/fk184xpbcjnksal1k5ls2r4rlan5fri0-munin-2.0.25/lib/.munin-update-wrapped line 14.
BEGIN failed--compilation aborted at /nix/store/fk184xpbcjnksal1k5ls2r4rlan5fri0-munin-2.0.25/lib/.munin-update-wrapped line 14.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13999
