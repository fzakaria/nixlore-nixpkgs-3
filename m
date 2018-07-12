From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mesa: free up floating point textures (patents expired), 8.1.2 -> 8.1.4
Date: Thu, 12 Jul 2018 09:52:44 +0000
Message-ID: <43378.c404457267@nixpkgs.nixlore.dev>
In-Reply-To: <43378@nixpkgs.nixlore.dev>
References: <43378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43378#issuecomment-404457267
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. @vcunat .
I did everything we talked about.

---

And also I did:

6. Cleared-out `mesa` and `all-packages` from defunct `--disable/enable-glx-rts`, `--disable/enable-sysfs` flags. And removed patch-fix for `grsecurity/PaX`.

---

`meson` build (4., 5.), TLDR: `won’t fix`

I tried to force forward `meson` build. Locally translated most of `configureFlags` to `mesonFlags`.
Not every flag seems able to be translated. Couple of flags (`dri` looks like redundant to `dri3`) was leaved-out from configuration in `meson` configurations.

We have `autoreconfHook`, `patchPhase`, `postInstall` and `postFixup`, `passthru`s, chain on top of it. So I think the person with deeper understanding of `mesa` staging on NixOS needed, to make right choices on transition from `autotools` to `meson` build.

---

I refactored all to 5 commits.
