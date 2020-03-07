From: "robx" <robx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.postgrest broken
Date: Sat, 07 Mar 2020 08:34:26 +0000
Message-ID: <81801.c596061912@nixpkgs.nixlore.dev>
In-Reply-To: <81801@nixpkgs.nixlore.dev>
References: <81801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81801#issuecomment-596061912
X-GitHub-Login: robx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've uploaded a version of configurator-pg that allows base-4.13, thanks for the report.

Note that postgrest itself appears to need some bounds relaxed; the following is output from building with stack and lts-15.2:
```
In the dependencies for postgrest-6.0.2:
    base-4.13.0.0 from stack configuration does not match >=4.9 && <4.13  (latest matching version is 4.12.0.0)
    configurator-pg must match >=0.1 && <0.2, but the stack configuration has no specified version  (latest
                    matching version is 0.1.0.3)
    hasql-transaction-1.0.0.1 from stack configuration does not match >=0.7.2 && <0.8  (latest matching version
                              is 0.7.2)
    interpolatedstring-perl6 must match >=1 && <1.1, but the stack configuration has no specified version 
                             (latest matching version is 1.0.2)
    lens-4.18.1 from stack configuration does not match >=4.14 && <4.18  (latest matching version is 4.17.1)
    lens-aeson-1.1 from stack configuration does not match >=1.0.1 && <1.1  (latest matching version is 1.0.2)
    network-3.1.1.1 from stack configuration does not match <2.9  (latest matching version is 2.8.0.1)
    optparse-applicative-0.15.1.0 from stack configuration does not match >=0.13 && <0.15  (latest matching
                                  version is 0.14.3.0)
    regex-tdfa-1.3.1.0 from stack configuration does not match >=1.2.2 && <1.3  (latest matching version
                       is 1.2.3.2)
    swagger2-2.5 from stack configuration does not match >=2.4 && <2.5  (latest matching version is 2.4)
    time-1.9.3 from stack configuration does not match >=1.6 && <1.9  (latest matching version is 1.8.0.4)
    warp-3.3.9 from stack configuration does not match >=3.2.12 && <3.3  (latest matching version is 3.2.28)
needed since postgrest is a build target.
```
