From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove redundant services.dovecot2.package option
Date: Sat, 23 Apr 2016 10:49:12 +0000
Message-ID: <14898.c213719316@nixpkgs.nixlore.dev>
In-Reply-To: <14898@nixpkgs.nixlore.dev>
References: <14898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14898#issuecomment-213719316
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am for keeping the `package` option for this as well as for all other service modules. For the following (general) reasons:
- There might be multiple equivalent packages available for one service. For example mariadb vs mysql (or open/oracele- jre/jdk). Globally overwriting mysql with mariadb is just wrong and will cause harm.
- For multiple package versions. A few months ago we had multiple versions of dovecot. A global overwrite will once again break everything. Every package that depends on dovecot20 might break if it gets supplied dovecot22 due global overwrite.
- You might want different feature sets for every use case. A package used in a service module (dovecot module) should have less features and maybe some extra security flags enabled while the package used in a users profile should be more verbose with extra debugging flags (for checking config files). Further one might use the dovecot package in lets say postfix (for delivery or authentication). Once again we want different security/feature flags for both.
- Multiple instances of a service might use different feature sets. Currently we don't have a generic way of defining multiple instances of the same service but we might have services that use the same underlying package. Having different feature/security sets for each is a good thing.
- It's possible to partially overwrite, add/remove/patch functionality or completely replace a package used by a service while leaving the rest of the system untouched and therefore overcome unforeseen breakages.

**Update** We can already define multiple service instances via nixos containers. Globally overwriting a package does have an even bigger impact if declarative containers come in play.
