From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport of #43811 jdk updates (help needed)
Date: Sat, 21 Jul 2018 09:53:35 +0000
Message-ID: <43842.c406784690@nixpkgs.nixlore.dev>
In-Reply-To: <43842@nixpkgs.nixlore.dev>
References: <43842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43842#issuecomment-406784690
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm referring to `meta. knownVulnerabilities `, here are some examles: https://search.nix.gsc.io/?q=knownVulnerabilities%20%3D&i=nope&files=&repos=
That results in an error message like this, but still allows the user to bypass it if a working build is more important to them.

```
Known issues:
 - CVE-2013-1953

You can install it anyway by whitelisting this package, using the
following methods:

a) for `nixos-rebuild` you can add ‘autotrace-0.31.1’ to
   `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
   like so:

     {
       nixpkgs.config.permittedInsecurePackages = [
         "autotrace-0.31.1"
       ];
     }

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
‘autotrace-0.31.1’ to `permittedInsecurePackages` in
~/.config/nixpkgs/config.nix, like so:

     {
       permittedInsecurePackages = [
         "autotrace-0.31.1"
       ];
     }
```
