From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hydra not building - known issue, but no warning in manual for hydra
Date: Fri, 13 Jan 2017 03:36:10 +0000
Message-ID: <21424.c272352987@nixpkgs.nixlore.dev>
In-Reply-To: <21424@nixpkgs.nixlore.dev>
References: <21424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21424#issuecomment-272352987
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using hydra from master yields:

```
Jan 13 03:31:53 hydra hydra-server[2566]: [warn] Unicode::Encoding plugin is auto-applied, please remove this from your appclass and make sure to define "encoding" config
Jan 13 03:31:53 hydra hydra-server[2566]: Compress::Raw::Bzip2 version 2.07 required--this is only version 2.064 at /nix/store/v4b73k27ijng18d38d79hghxmjisif1k-hydra-perl-deps/lib/perl5/site_perl/5.22.2/IO/Compress/Adapter/Bzip2.pm line 9.
Jan 13 03:31:53 hydra hydra-server[2566]: BEGIN failed--compilation aborted at /nix/store/v4b73k27ijng18d38d79hghxmjisif1k-hydra-perl-deps/lib/perl5/site_perl/5.22.2/IO/Compress/Adapter/Bzip2.pm line 9.
Jan 13 03:31:53 hydra hydra-server[2566]: Compilation failed in require at /nix/store/v4b73k27ijng18d38d79hghxmjisif1k-hydra-perl-deps/lib/perl5/site_perl/5.22.2/IO/Compress/Bzip2.pm line 11.
Jan 13 03:31:53 hydra hydra-server[2566]: BEGIN failed--compilation aborted at /nix/store/v4b73k27ijng18d38d79hghxmjisif1k-hydra-perl-deps/lib/perl5/site_perl/5.22.2/IO/Compress/Bzip2.pm line 11.
Jan 13 03:31:53 hydra hydra-server[2566]: Compilation failed in require at /nix/store/b20crf8yisk36kwnvfdiqcqf0d8ryih4-hydra-2016-12-09/libexec/hydra/lib/Hydra/View/NixExprs.pm line 7.
Jan 13 03:31:53 hydra hydra-server[2566]: BEGIN failed--compilation aborted at /nix/store/b20crf8yisk36kwnvfdiqcqf0d8ryih4-hydra-2016-12-09/libexec/hydra/lib/Hydra/View/NixExprs.pm line 7.
Jan 13 03:31:53 hydra hydra-server[2566]: Compilation failed in require at /nix/store/v4b73k27ijng18d38d79hghxmjisif1k-hydra-perl-deps/lib/perl5/site_perl/5.22.2/Catalyst/Utils.pm line 309.
Jan 13 03:31:53 hydra hydra-server[2566]: Compilation failed in require at /nix/store/v4b73k27ijng18d38d79hghxmjisif1k-hydra-perl-deps/lib/perl5/site_perl/5.22.2/Catalyst/ScriptRunner.pm line 50.
```

looks like we just don't have a working hydra? What is hydra.nixos.org running?
