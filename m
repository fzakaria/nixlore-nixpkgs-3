From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Structured patches
Date: Thu, 03 Dec 2026 14:40:23 +0000
Message-ID: <39392.c7381837804@nixpkgs.nixlore.dev>
In-Reply-To: <39392@nixpkgs.nixlore.dev>
References: <39392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39392#issuecomment-7381837804
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe CVE tracking is entirely resolved by convention established in https://github.com/NixOS/nixpkgs/issues/15660.

we have patches coming in thru a few different mechanisms that aren't legible that way so far, tho i'm not aware of any there addressing CVEs:

- `patches/series` (copying patches from other distros; 60 as of writing)
- patches applied by `patch -p1 < ${...}` in say `postPatch` (8 as of writing)

in that sense, we might want to encourage use of `patches` over those.
if that's done, we should have quite a bit exposed, in the sense the patches already land in SBOMs as well.

that maybe raises the question if relevant use-cases here may be addressed with @acuteaangle's suggestion of having info generally be included in the in-patch description, rather than having formal metadata, given this idea had been suggested [for GSoC](https://github.com/NixOS/GSoC/blob/main/ideas/2026.md#enhanced-patch-information-extraction) earlier as well.

a few of the fields mentioned:

- patched version
- upstream issue url
- patch type
- nixpkgs patch sunset condition

what might we gain then, concretely, if these were raised from human-readable (descriptions) to machine-readable, using their own designated fields (in `meta` or whatnot)?
