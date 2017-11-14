From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] docs: clarify package and module option naming
Date: Tue, 14 Nov 2017 18:23:34 +0000
Message-ID: <31668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31668
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, lately I've been entertaining myself by thinking about package attribute and module names. There is, from what I can tell, a general agreement about these but I was thinking it may be good to clarify it in the documentation. So, I put together this PR to try to roughly codify the current convention as I understand it.

My understanding comes from these observations:

  - The [12.1. Syntax](https://nixos.org/nixpkgs/manual/#sec-syntax) section of the Nixpkgs manual states

    > Use lowerCamelCase for variable names, not UpperCamelCase.

    It also says

    > TODO: naming of attributes in all-packages.nix?

  - In [12.2. Package naming](https://nixos.org/nixpkgs/manual/#sec-package-naming) it says

    > Dashes in the package name should be preserved in new variable names, rather than converted to underscores (which was convention up to around 2013 and most names still have underscores instead of dashes) — e.g., `http-parser` instead of `http_parser`.

    which I've taken to hold also for package attribute names but I don't know if the above text actually states this. Especially considering the TODO mentioned previously.

  - The issue tracker includes some discussions about attribute naming and my feeling is that there is a general consensus that package attribute names should be hyphenated. See, e.g., https://github.com/NixOS/nixpkgs/issues/9456.

  - For NixOS modules I haven't been able to find any authoritative source for naming modules. Looking at the names in NixOS today it seems clear that camel case is used in general but the hyphenated style is used whenever a specific package is referenced.

    For example, we have `services.dd-agent.jmxConfig` (and interestingly also `services.dd-agent.api_key`).

  - I found one example of moving from a hyphenated to a "camelized" module name. Namely, https://github.com/NixOS/nixpkgs/pull/26083, where `programs.zsh.oh-my-zsh` was aliased to `programs.zsh.ohMyZsh`. Are there further examples? This is relatively recent so would this indicate a emerging preference? In my PR I have followed the more common hyphenated style.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31668
base-commit: 26798bd6e07cb56b31faa6d7ab8ce814e6d040cf
