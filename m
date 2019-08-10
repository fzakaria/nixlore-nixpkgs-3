From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_ExifTool_11.50_won=E2=80=99t_launch_on_macOS?=
Date: Sat, 10 Aug 2019 15:31:17 +0000
Message-ID: <63111.c520157718@nixpkgs.nixlore.dev>
In-Reply-To: <63111@nixpkgs.nixlore.dev>
References: <63111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63111#issuecomment-520157718
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is specifically an instance of #35353 (the shebang line is too long for macOS), not #2146 or #11133 (shebang lines can’t point to interpreted scripts on macOS).

The shebang line I’m getting is

    #!/nix/store/kdhrydba180yvgwifsvqc4my23lgkjip-perl-5.28.2/bin/perl -w -I/nix/store/                     kdhrydba180yvgwifsvqc4my23lgkjip-perl-5.28.2/lib/perl5/site_perl -I/nix/store/                          kdhrydba180yvgwifsvqc4my23lgkjip-perl-5.28.2/lib/perl5/site_perl -I/nix/store/                          kdhrydba180yvgwifsvqc4my23lgkjip-perl-5.28.2/lib/perl5/site_perl -I/nix/store/                          kdhrydba180yvgwifsvqc4my23lgkjip-perl-5.28.2/lib/perl5/site_perl -I/nix/store/                          kdhrydba180yvgwifsvqc4my23lgkjip-perl-5.28.2/lib/perl5/site_perl -I/nix/store/                          a5m191w2rd87nki7plk8ja9kl5hr5f2i-perl5.28.2-Image-ExifTool-11.50/lib/perl5/site_perl

which is 558 characters. The interpreter, `/nix/store/kdhrydba180yvgwifsvqc4my23lgkjip-perl-5.28.2/bin/perl`, is a binary.
