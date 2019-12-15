From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chromium: 78.0.3904.108 -> 79.0.3945.79
Date: Sun, 15 Dec 2019 00:15:45 +0000
Message-ID: <75516.c565764984@nixpkgs.nixlore.dev>
In-Reply-To: <75516@nixpkgs.nixlore.dev>
References: <75516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75516#issuecomment-565764984
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that chromium 79 can use GL on NVIDIA and radeon if it is started with `--use-gl=egl`. I am looking into what changed between 78 -> 79 w.r.t. GLX and EGL. (Note that `--use-gl=egl` appears to be very buggy on NVIDIA.)

Update 1: everything is working properly on both NVIDIA and radeon with `--use-gl=desktop`, so there is something going wrong with the default `--use-gl=any` during initialization.

Update 2: the passthrough command decoder was enabled by default (`--use-cmd-decoder=passthrough`), and that causes `gl_factory.cc` to mess with `allowed_impls`, probably removing `desktop` from position 0.
