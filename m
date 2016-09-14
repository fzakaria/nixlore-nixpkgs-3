From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting unFree for overriden, pinned packages
Date: Wed, 14 Sep 2016 11:07:32 +0000
Message-ID: <18527.c246979510@nixpkgs.nixlore.dev>
In-Reply-To: <18527@nixpkgs.nixlore.dev>
References: <18527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18527#issuecomment-246979510
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat could you make a clear example?

Edit: I've tried with `inherit (config // { config.nixpkgs.config.packageOverrides = { }; });` and I get the same error I initially had:

```
error: Package ‘idea-ultimate-2016.2.4’ in ‘/nix/store/haawb90f29ick4frkfz3q9g9rxclb77n-nixpkgs-b4e2b6bc6aac50094dad02a01d34d0aaca7eb3f4-src/pkgs/applications/editors/idea/default.nix:33’ has an unfree license (‘unfree’), refusing to evaluate.
a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.nixpkgs/config.nix.

(use ‘--show-trace’ to show detailed location information)
```
