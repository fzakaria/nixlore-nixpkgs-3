From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/9]_meson:_0.46.1_=E2=86=92_0.48.2?=
Date: Sun, 21 Oct 2018 22:01:46 +0000
Message-ID: <46020.c431708078@nixpkgs.nixlore.dev>
In-Reply-To: <46020@nixpkgs.nixlore.dev>
References: <46020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46020#issuecomment-431708078
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that might cause trouble for some esoteric reason: https://github.com/mesonbuild/meson/pull/1620

Apparently Xorg in particular actually looks at stuff after `\0` or and loads it through dlopen or something like that. We're obviously not building Xorg with meson so it might be fine?
