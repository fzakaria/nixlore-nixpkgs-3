From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building nixpkgs.haskell.packages.ghcjs.distributive fails
Date: Sun, 10 Jun 2018 20:34:59 +0000
Message-ID: <41806.c396079920@nixpkgs.nixlore.dev>
In-Reply-To: <41806@nixpkgs.nixlore.dev>
References: <41806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41806#issuecomment-396079920
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is that somehow two different versions of the same library got depended on. Scanning through the error, it looks like the core libraries built with the compiler have each have two versions; one with a hash suffix and one without. The hashless core libs only depend on hashless core libs, and hashed non-core libs never depend on hashless core libs.

So somewhere, something is introducing new versions of the core libs.
