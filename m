From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] callCabal2nix: Don't rebuild unchanged cabal file (Fixed #23880)
Date: Tue, 05 Dec 2017 19:53:20 +0000
Message-ID: <30751.c349421329@nixpkgs.nixlore.dev>
In-Reply-To: <30751@nixpkgs.nixlore.dev>
References: <30751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30751#issuecomment-349421329
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PierreR `fetchFromGitHub` is a fixed output derivation. If you don't change the `sha256` argument, then any changes to the other arguments will not trigger a rebuild, even if such a rebuild would fail since the `src` hash is wrong. Notice that your nixpaste link contains a `fetchFromGitHub` expression that does not build. To test this, you can use `--check`, like `nix-build release.nix -A language-puppet_latest.src --check`, if you add `language-puppet_latest` to the `release.nix` output. The reason that you did not notice this is that you kept the `sha256` from a different version that you had successfully built, which told Nix not to retry the src download, and just use the old one.

I think `fetchFromGitHub` used to not exhibit this behavior, and would get treated as a different derivation if only the rev changed and not the sha (which would fail), so that might be why this used to work for you.

**TL;DR:** This is `fetchFromGitHub`'s fault, not `callCabal2nix`'s. You need to update your `sha256`.
