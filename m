From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: link againest libudev for linux, fix #2731
Date: Tue, 10 Jun 2014 10:48:23 +0000
Message-ID: <2784.c45598827@nixpkgs.nixlore.dev>
In-Reply-To: <2784@nixpkgs.nixlore.dev>
References: <2784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2784#issuecomment-45598827
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I see currently about libudev are hacks symlinking .1 version to .0 version. That is dangerous in general (different ABI), and I don't see how it would be solved by mesa changes, as mesa correctly searches for both .0 and .1.

Anyway, it's probably good to do this, only it seems cleaner to patch the dlopen call directly https://github.com/vcunat/nixpkgs/commit/2495178 (beware, the commit is atop an unusual branch).
