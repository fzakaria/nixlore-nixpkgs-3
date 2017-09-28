From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perl-Mail-SPF: fix lib path
Date: Thu, 28 Sep 2017 17:40:03 +0000
Message-ID: <29904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29904
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The `MailSPF` Perl module can't be included as a library in other Perl modules because it puts library code in `$out/lib/perl5` instead of `$out/lib/perl5/site_perl`.

I'm not familiar with Perl and the way Nixpkgs works with Perl, but basically, without this patch, having `MailSPF` in `buildInputs` doesn't add it to the `PERL5LIB` environment variable, while all other Perl dependencies in `buildInputs` that install library code to `$out/lib/perl5/site_perl` are automatically added to `PERL5LIB`. After this patch, `MailSPF` is properly added to `PERL5LIB`.

###### Things done

Force the install library path to be  `$out/lib/perl5/site_perl`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29904
base-commit: dffd77b037c48a845cac73aa2edf6234d2210987
