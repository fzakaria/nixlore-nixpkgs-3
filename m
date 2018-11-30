From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromiumOzone: init new chromium derivative package for Wayland
Date: Fri, 30 Nov 2018 03:19:54 +0000
Message-ID: <50486.c443077459@nixpkgs.nixlore.dev>
In-Reply-To: <50486@nixpkgs.nixlore.dev>
References: <50486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50486#issuecomment-443077459
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I've got it building, and getting past the initial `minigbm` problems. However, I can't get it working due to issues with `libGLESv2.so.2`.

I've tried having `libGL` in `buildInputs`, as well as, `libglvnd`, but they both result in the same error. I'm not sure if some additional source patches are needed to work properly with nixpkgs's usage of GL?

`[6662:6662:1129/191754.584226:ERROR:egl_util.cc(59)] Failed to load GLES library: libGLESv2.so.2: cannot open shared object file: No such file or directory`
