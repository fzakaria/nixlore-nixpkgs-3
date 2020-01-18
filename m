From: "trusktr" <trusktr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: suggest checking options for declarative package mgmt
Date: Sat, 18 Jan 2020 01:54:59 +0000
Message-ID: <77960.c575855053@nixpkgs.nixlore.dev>
In-Reply-To: <77960@nixpkgs.nixlore.dev>
References: <77960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77960#issuecomment-575855053
X-GitHub-Login: trusktr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So `#ch-options` links to https://nixos.org/nixos/manual/options.html?

@jonringer's quote [from the forums](https://discourse.nixos.org/t/programs-foo-enable-true-vs-systempackages-foo-is-confusing/5534/9) is good. Here's an updated version with more detail:

---

Generally it is recommended to use _options_ instead of `environment.systemPackages` for configuring which packages are installed. Search available options at [nixos.org/nixos/options.html](https://nixos.org/nixos/options.html). Options are smart about system effects needed for applications/services to run correctly.

For example,
- setting `virtualization.docker.enable = true` will create the necessary groups, install the docker-daemon, install the docker cli, and a few other things to enable normal docker usage.
- setting `programs.zsh.enable = true` will install `zsh` along with `nix-zsh-completions` and other features by default, whereas installing `zsh` by writing `environment.systemPackages = [pkg.zsh]` will install only `zsh` without `nix-zsh-completions` or other features.

Not all packages are available with a `programs.<package-name>.enable` (or similar) option, and in those cases installing them via `environment.systemPackages` is the only way.

---
