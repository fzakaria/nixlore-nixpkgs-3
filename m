From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build broken on master and 18.03
Date: Fri, 20 Apr 2018 00:49:08 +0000
Message-ID: <39001.c382927309@nixpkgs.nixlore.dev>
In-Reply-To: <39001@nixpkgs.nixlore.dev>
References: <39001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39001#issuecomment-382927309
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Since this change, I get an error trying to start `hydra-server`. From the log of a test:~~

```
hydra# [   38.522286] hydra-server[1020]: Can't locate CatalystX/RoleApplicator.pm in @INC (you may need to install the CatalystX::RoleApplicator module) (@INC contains: /nix/store/yfhzsc7lpizxb76d9300sy9jawakk5j3-hydra-2017-11-21/libexec/hydra/lib /nix/store/9a33c872rlgda3zqf4x05izyl5jv2hr6-hydra-perl-deps/lib/perl5/site_perl/5.24.3/x86_64-linux-thread-multi /nix/store/9a33c872rlgda3zqf4x05izyl5jv2hr6-hydra-perl-deps/lib/perl5/site_perl/5.24.3 /nix/store/9a33c872rlgda3zqf4x05izyl5jv2hr6-hydra-perl-deps/lib/perl5/site_perl /nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/lib/perl5/site_perl/5.24.3/x86_64-linux-thread-multi /nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/lib/perl5/site_perl/5.24.3 /nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/lib/perl5/site_perl /nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/lib/perl5/5.24.3/x86_64-linux-thread-multi /nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/lib/perl5/5.24.3 .) at /nix/store/yfhzsc7lpizxb76d9300sy9jawakk5j3-hydra-2017-11-21/libexec/hydra/lib/Hydra.pm line 22.
hydra# [   38.542486] hydra-server[1020]: BEGIN failed--compilation aborted at /nix/store/yfhzsc7lpizxb76d9300sy9jawakk5j3-hydra-2017-11-21/libexec/hydra/lib/Hydra.pm line 22.
hydra# [   38.548678] hydra-server[1020]: Compilation failed in require at /nix/store/9a33c872rlgda3zqf4x05izyl5jv2hr6-hydra-perl-deps/lib/perl5/site_perl/5.24.3/Catalyst/Utils.pm line 309.
hydra# [   38.555978] systemd[1]: hydra-server.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
hydra# [   38.558857] systemd[1]: hydra-server.service: Failed with result 'exit-code'.
```

*edit*: It's not quite that simple. I get the same error using the parent commit and adding `boost` to Nix's `propagatedBuildInputs`. I'm not sure where this is coming from, but it was introduced since b239b00c4871be44e8d52d72bb2de9ceb27e8c64

*edit 2*: Sorry for the noise, my issue was unrelated to this one. I've created a PR for it in #39314.
