From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/9]_meson:_0.46.1_=E2=86=92_0.48.2?=
Date: Mon, 22 Oct 2018 19:30:08 +0000
Message-ID: <46020.c431949779@nixpkgs.nixlore.dev>
In-Reply-To: <46020@nixpkgs.nixlore.dev>
References: <46020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46020#issuecomment-431949779
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, 22 Oct 2018 19:08:28 +0000 (UTC), Jan Tojnar <notifications@github.com> wrote:
> > Oh no, not rpath troubles again! :3
>
> I would say that in this case the issues do not originate from meson but our own `ld-wrapper` – for some reason, nixpkgs push gcc into rpath.

Well regardless thanks for tackling this!

>
> > FWIW found this from upstream that looks relevant: [mesonbuild/meson@4d7de6c](https://github.com/mesonbuild/meson/commit/4d7de6c1225ff7645be845c293769e3cf361b513) (upstream PR4381). Which seems to address the portion of the rpath handling that appeared problematic to me last time I looked into this, I think O:).
>
> Yes, it is equivalent to this portion of https://github.com/NixOS/nixpkgs/blob/ef356158e070139602922b5a8ebd5ac1420db50e/pkgs/development/tools/build-managers/meson/fix-rpath.patch#L7-L8, that I introduced as a fix for the store-path relativization as mentioned in https://github.com/NixOS/nixpkgs/pull/46020#issuecomment-431617225

Ha! Well, my apologies for not noticing.  I'm laughing though because I
*did* make sure that you weren't the PR author before linking it :D.

Sorry for the noise, carry on :3.

>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/46020#issuecomment-431940893Non-text part: text/html
