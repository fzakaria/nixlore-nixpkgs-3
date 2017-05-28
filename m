From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dkimproxy: init at 1.4.1
Date: Sun, 28 May 2017 16:53:17 +0000
Message-ID: <26147.c304526507@nixpkgs.nixlore.dev>
In-Reply-To: <26147@nixpkgs.nixlore.dev>
References: <26147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26147#issuecomment-304526507
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out `buildPerlPackage` was actually required: without it, `dkim_responder.pl` fails with the following error message:
```
Can't locate MIME/Entity.pm in @INC (you may need to install the MIME::Entity module) (@INC contains: /nix/store/vapgb6j9jydhklv1zas4a9syii6mwbf5-dkimproxy-1.4.1/lib /nix/store/vapgb6j9jydhklv1zas4a9syii6mwbf5-dkimproxy-1.4. /home/ekleog/.nix-profile/lib/perl5/site_perl /nix/var/nix/profiles/default/lib/perl5/site_perl /run/current-system/sw/lib/perl5/site_perl/5.24.1/x86_64-linux-thread-multi /run/current-system/sw/lib/perl5/site_perl/5.24.1 /run/current-system/sw/lib/perl5/site_perl /nix/store/fd7m7yxql9nx05arfcqnwfh7vdwcgvxb-perl-5.24.1/lib/perl5/site_perl/5.24.1/x86_64-linux-thread-multi /nix/store/fd7m7yxql9nx05arfcqnwfh7vdwcgvxb-perl-5.24.1/lib/perl5/site_perl/5.24.1 /nix/store/fd7m7yxql9nx05arfcqnwfh7vdwcgvxb-perl-5.24.1/lib/perl5/5.24.1/x86_64-linux-thread-multi /nix/store/fd7m7yxql9nx05arfcqnwfh7vdwcgvxb-perl-5.24.1/lib/perl5/5.24.1 .) at /home/ekleog/.nix-profile/bin/dkim_responder.pl line 26.
BEGIN failed--compilation aborted at /home/ekleog/.nix-profile/bin/dkim_responder.pl line 26.
```

As I don't really know the perl infrastructure in nixos (and not much more perl, actually), I don't know of any other way of fixing this than by going back to `buildPerlPackage`.
