From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Salt-master: external_auth with pam authentication fails
Date: Tue, 07 Nov 2017 17:25:50 +0000
Message-ID: <31330.c342558008@nixpkgs.nixlore.dev>
In-Reply-To: <31330@nixpkgs.nixlore.dev>
References: <31330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31330#issuecomment-342558008
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aneeshusa Thanks for your quick repy.

I have just added `super.pam` to extraInputs (I have already been using such a mechanism to get pycopg2) but without success:
```
    packageOverrides = super:
      let self = super.pkgs;
          salt = super.salt.override {
            extraInputs = [super.python2Packages.psycopg2 super.pam];
          };
      in { inherit salt; };
```

> If that doesn't work, you'll likely need to use overrideAttrs to inject pam in somewhere else.

If you can give me more context, I will try this second option.
