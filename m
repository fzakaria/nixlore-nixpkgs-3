From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zziplib: CVE-2018-17828
Date: Sun, 16 Jun 2019 10:19:26 +0000
Message-ID: <63189.r250225141@nixpkgs.nixlore.dev>
In-Reply-To: <63189@nixpkgs.nixlore.dev>
References: <63189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63189#pullrequestreview-250225141
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a modified version as 3aa8f9448c.  Problems:
 - `fetchpatch` changes the patch, so the hash from `nix-prefetch-url` (or where you took it) can't be used
 - naming after the CVE is a good practice, as e.g. the roundup tool relies on that for detection
