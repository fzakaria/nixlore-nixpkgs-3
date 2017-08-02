From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage is broken
Date: Wed, 02 Aug 2017 15:02:30 +0000
Message-ID: <23282.c319699956@nixpkgs.nixlore.dev>
In-Reply-To: <23282@nixpkgs.nixlore.dev>
References: <23282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23282#issuecomment-319699956
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've started a PR (#24991) for a replacement for the whole thing. My PR uses nix to do what cargo normally does:
- the current `buildRustPackage` is calling cargo to build packages from scratch, i.e. build products are not shared between packages
- my solution builds individual crates by calling rustc directly, and uses nix to take care of rebuilding dependencies.

As mentionned in the PR, there are a number of things that still need to be done, I wouldn't mind help.
