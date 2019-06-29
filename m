From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mesa Darwin support
Date: Sat, 29 Jun 2019 13:39:29 +0000
Message-ID: <63912.c506957735@nixpkgs.nixlore.dev>
In-Reply-To: <63912@nixpkgs.nixlore.dev>
References: <63912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63912#issuecomment-506957735
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine for me, as for the differences in configuration summary, the only differences are the addition of `r100` and the removal of `omxbellagio` for me. (on x86_64)

old -> new
```diff
<         DRI drivers:     r200 nouveau i915 i965
---
>         DRI drivers:     i915 i965 r100 r200 nouveau

<         Gallium st:      mesa xa xvmc xvmc vdpau omxbellagio va nine
---
>         Gallium st:      mesa xa xvmc xvmc vdpau va nine

< Build targets in project: 206
---
> Build targets in project: 205
```
