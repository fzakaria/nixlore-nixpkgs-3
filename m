From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-* and fetch* improvements
Date: Fri, 03 Oct 2014 10:24:22 +0000
Message-ID: <4107.c57778138@nixpkgs.nixlore.dev>
In-Reply-To: <4107@nixpkgs.nixlore.dev>
References: <4107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4107#issuecomment-57778138
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c: true; I was more concerned about needing pgp to download things... Note that specifying URL and signature is **not** an output fixation, in fact (if upstream updates it in-place, we do want to trigger a rebuild of all dependents).

**Proposal**: if hash is missing but signature is specified, then download, check signature, output the hash (iff check OK), and fail. This avoids depending on pgp (and doing the work) when hash is specified.
