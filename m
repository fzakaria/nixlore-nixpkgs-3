From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [19.09] Revert 1.1.1e update and apply CVE-2019-1551 patch
Date: Sat, 21 Mar 2020 08:20:30 +0000
Message-ID: <82928.c602012993@nixpkgs.nixlore.dev>
In-Reply-To: <82928@nixpkgs.nixlore.dev>
References: <82928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82928#issuecomment-602012993
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with this PR, except for tiny bits:
 - `fetchurl` is risky, as the hash may break at some later point, so I just copied the two small patches into nixpkgs repo
 - I used directly the commit hashes reachable from official release, not those in the upstream PR

(and I pushed that)

In any case, this CVE is rather low severity &ndash; upstream even didn't bother to release a new 1.1.1 for months after publishing a fix.
