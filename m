From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest sha256 for git-annex appears to be out of date
Date: Mon, 04 Mar 2019 19:11:47 +0000
Message-ID: <56836.c469382641@nixpkgs.nixlore.dev>
In-Reply-To: <56836@nixpkgs.nixlore.dev>
References: <56836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56836#issuecomment-469382641
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this problem still exists in recent versions of the master branch, then it's appropriate to update the sha265 value in the configuration-common.nix file. This phenomenon has nothing to do with Darwin. It's a consequence of the fact that we cannot use the source tarball for git-annex from Hackage, so we cannot auto detect the appropriate hash value easily when an update comes out.
