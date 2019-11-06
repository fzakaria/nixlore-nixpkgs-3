From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: munin-node cannot start
Date: Wed, 06 Nov 2019 12:44:51 +0000
Message-ID: <70930.c550293457@nixpkgs.nixlore.dev>
In-Reply-To: <70930@nixpkgs.nixlore.dev>
References: <70930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70930#issuecomment-550293457
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tohl I did this:

```
    nixpkgs.config.packageOverrides = super: {
      # https://github.com/NixOS/nixpkgs/issues/70930
      # perl 5.30 breaks plugins
      munin = super.munin.override {
        perlPackages = super.perl528Packages;
        rrdtool = super.rrdtool.override {
          perl = super.perl528Packages.perl;
        };
      };
    };
```

And both munin-node and munin-cron seem to work.

The solution above didn't seem to work because 19.03 has perl 5.28.1 and whatever I'm on has 5.28.2.
