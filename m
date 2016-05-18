From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive package list: 2015-09-17 -> 2016-05-15
Date: Wed, 18 May 2016 08:56:23 +0000
Message-ID: <15488.c219966078@nixpkgs.nixlore.dev>
In-Reply-To: <15488@nixpkgs.nixlore.dev>
References: <15488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15488#issuecomment-219966078
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fixedHashes.nix` contains hashes of the resulting store paths (for non-binary packages). That way you won't get rebuild even if stdenv changes. Without it, all texlive packages will get redownloaded/rebuilt every now and then, consuming space again.
