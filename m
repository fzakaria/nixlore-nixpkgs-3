From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomcat service: fix webapps default option
Date: Mon, 11 Jun 2018 00:11:39 +0000
Message-ID: <40657.c396093169@nixpkgs.nixlore.dev>
In-Reply-To: <40657@nixpkgs.nixlore.dev>
References: <40657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40657#issuecomment-396093169
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks evaluation on master (and 18.03) since `tomcat85` is not defined in that context. The previous `tomcat` reference would still work since `tomcat` referes to `cfg.package` which (per default) points to `pkgs.tomcat85`.

Running the bundled nixos-test would have shown:

```
⇒  nix-build -I nixpkgs=. ./nixos/tests/tomcat.nix --no-out-link
error: undefined variable 'tomcat85' at …/nixpkgs/nixos/modules/services/web-servers/tomcat.nix:112:21
(use '--show-trace' to show detailed location information)

```


The output from hydra can be found at https://hydra.nixos.org/jobset/nixos/release-18.03#tabs-errors.

Just to be sure lets ask what @GrahamcOfBorg thinks about this.
@GrahamcOfBorg test tomcat
