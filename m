From: "bomba5" <bomba5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: Add resumable flag
Date: Tue, 08 Dec 2026 13:52:54 +0000
Message-ID: <589505.c7519114409@nixpkgs.nixlore.dev>
In-Reply-To: <589505@nixpkgs.nixlore.dev>
References: <589505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589505#issuecomment-7519114409
X-GitHub-Login: bomba5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208135254.q9JPggGoK3RnZDLWyaxLVKSmaLiRzEX28rk5JMCZm00@z>

Tested this on x86_64-linux at the PR head (4b6d66e).

The fix works for the case in #580434 (segger-jlink, `curlOpts = "--data accept_license_agreement=accepted"`):

- `segger-jlink.src` as is: `curl: (43) HTTP upload cannot be resumed`, same as on nixos-26.05 today.
- `segger-jlink.src.overrideAttrs (o: { resumable = false; })`: downloads `JLink_Linux_V970_x86_64.tgz` (72 MB) and the hash matches.

The three `tests.fetchRepoProject.` failures in the nixpkgs-review run above don't reproduce for me.

That looks unrelated to this change, likely a flaky network fetch in that run.

Two suggestions so this closes the issue:

1. Set `resumable = false;` in the `fetchurl` call in `pkgs/by-name/se/segger-jlink/package.nix` in this PR as well, and add `Closes #580434`.
As it stands, the PR adds the knob but segger-jlink still fails.
2. Once it is merged, a `backport release-26.05` label: curl 8.23.0 reached 26.05 through the backport in #574255, so stable users hit this today.
