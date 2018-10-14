From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] httping: add libintl to buildInputs on Darwin
Date: Sun, 14 Oct 2018 13:20:14 +0000
Message-ID: <48188.c429625949@nixpkgs.nixlore.dev>
In-Reply-To: <48188@nixpkgs.nixlore.dev>
References: <48188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48188#issuecomment-429625949
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iwinux this is good to go this way.

When pulling source archives from GitHub or other git forges the SHA hash is computed on the **content** of the archive **after unpacking**. That hash can be computed manually with `nix-prefetch-url --unpack <url>`.
And you also have to use `fetchFromGitHub` or `fetchgit` or `fetchzip` instead of `fetchurl`.

For this simple package we can avoid that and just fetch the stable source archive the author is publishing on its website.
