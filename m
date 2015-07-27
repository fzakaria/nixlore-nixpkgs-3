From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/19] Add eclipse plugins
Date: Mon, 27 Jul 2015 21:05:36 +0000
Message-ID: <9020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9020
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds a function to create a `bin/eclipse` file for a given Eclipse derivation such that a given list of plugins are available to that Eclipse. A number of initial plugins are provided. Example usage:

``` nix
{
  myEclipse = with eclipses; eclipseWithPlugins {
    eclipse = eclipse_sdk_45;
    plugins = with plugins; [
      anyedittools emacsplus
      findbugs color-theme
      checkstyle eclemma testng
    ];
  };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9020
base-commit: 8958841d39419819833769bc976a8dc8872caf9a
