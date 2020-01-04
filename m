From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry2nix: init at 1.1.0
Date: Sat, 04 Jan 2020 20:29:28 +0000
Message-ID: <76646.c570817266@nixpkgs.nixlore.dev>
In-Reply-To: <76646@nixpkgs.nixlore.dev>
References: <76646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76646#issuecomment-570817266
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of our [macOS Travis jobs](https://travis-ci.com/dapphub/dapptools/jobs/272345595#L579-L582) seems to be broken since this got merged.

The error is:

```
$ nix-env -i ShellCheck
grep -RHL --exclude-dir node_modules node src/*/libexec | xargs shellcheck --exclude=2001

error: attribute 'fromTOML' missing, at /nix/store/6vni58c49p2pwmpzkjr7zsf1b2arsd98-nixpkgs-20.03pre207234.ec29bb50bf4/nixpkgs/pkgs/development/tools/poetry2nix/poetry2nix/lib.nix:27:20

(use '--show-trace' to show detailed location information)
```
