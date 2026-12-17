From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feyngame: simplify src fetching with postCheckout
Date: Thu, 17 Dec 2026 11:12:50 +0000
Message-ID: <603631.c7804065486@nixpkgs.nixlore.dev>
In-Reply-To: <603631@nixpkgs.nixlore.dev>
References: <603631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603631#issuecomment-7804065486
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does `forceFetchGit` do?

It tells `fetchFromGitLab` to use `fetchgit` to download the source, so it includes the `.git` directory metadata.

Without this (or some other argument that implies `forceFetchGit`, like `leaveDotGit`), the `fetchFromGitLab` function will use `fetchzip` to download the source code using the GitLab API, which is quicker but doesn't include the `.git` directory, so there's no way to run git commands in the hooks.
