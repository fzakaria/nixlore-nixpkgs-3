From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openmoji-black,openmoji-color: init at 12.0.0
Date: Tue, 22 Sep 2020 12:27:11 +0000
Message-ID: <70177.c696688156@nixpkgs.nixlore.dev>
In-Reply-To: <70177@nixpkgs.nixlore.dev>
References: <70177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70177#issuecomment-696688156
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bumped those versions without rebasing before, but now I see the crash you were mentioning. I've debugged this down to a problem in `fontforge`:

> ```
> malloc_consolidate(): invalid chunk size
> 
> Program received signal SIGSEGV, Segmentation fault.
> 0x00007ffff6af63c0 in SplineSetStroke () from /nix/store/1k5kvnxjfrvpqgwbadmisjpygnbbamfh-fontforge-20200314/lib/libfontforge.so.4
> ```

Upstream issue https://github.com/fontforge/fontforge/issues/4315 seems related, should we chime in there with this "real world" example of that crash?

In the meantime, we could either try downgrading fontforge for this font's scfbuild or admit defeat and use the prebuilt TTFs.
