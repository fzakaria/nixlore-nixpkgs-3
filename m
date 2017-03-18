From: "winniequinn" <winniequinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka: 1.4.2 -> 1.11.4
Date: Sat, 18 Mar 2017 21:37:26 +0000
Message-ID: <24019.c287576696@nixpkgs.nixlore.dev>
In-Reply-To: <24019@nixpkgs.nixlore.dev>
References: <24019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24019#issuecomment-287576696
X-GitHub-Login: winniequinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ndowens 

A few things:

* I looked into doing it with `fetchFromGitHub`. It would require `nodejs` and `ttfautohint` as dependencies, as well as [otfcc](https://github.com/caryll/otfcc) which is not currently packaged.

* I noticed other packages for GitHub-hosted fonts use the same `fetchurl` approach I am suggesting here, e.g. the popular [fira-code](https://github.com/NixOS/nixpkgs/blob/04d30023cfc5ee9e6797c60b58fbfa4121cc03a2/pkgs/data/fonts/fira-code/default.nix) and [hasklig](https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/pkgs/data/fonts/hasklig/default.nix).

* The packages that are using `fetchFromGitHub`, e.g. [source-code-pro](https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/pkgs/data/fonts/source-code-pro/default.nix), are easily able to do so because the associated GitHub repositories contain font files. This is not the case with fonts like Hasklig and present-day Iosevka.  (It was, however, the case for Iosevka 1.4.2.)

Given the above, do you still think that using `fetchFromGitHub` and building the fonts from scratch is required? I am not sure what the advantage would be in this particular case, especially given that many people, including myself, are already using the fonts released by the author and have verified that they work correctly.
