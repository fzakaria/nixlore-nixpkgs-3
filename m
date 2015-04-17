From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Preview: Emacs enhancements
Date: Fri, 17 Apr 2015 19:36:38 +0000
Message-ID: <7431.c94059324@nixpkgs.nixlore.dev>
In-Reply-To: <7431@nixpkgs.nixlore.dev>
References: <7431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7431#issuecomment-94059324
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another thing: Is emacsWithPackages mandatory? I patched our Emacs some time ago to automatically search each entry in NIX_PROFILES so we should be able to just install packages via nix-env or environment.systemPackages.

`emacsWithPackages` is orthogonal to the package updates. If you install packages in the normal way, they will continue to work. In fact, I have not made `emacsWithPackages` completely pure. Emacs will still get packages from the active profiles, but it will only search there after the explicit package list is exhausted.
