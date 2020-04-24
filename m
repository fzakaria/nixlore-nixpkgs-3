From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Fri, 24 Apr 2020 02:19:37 +0000
Message-ID: <84117.c618764681@nixpkgs.nixlore.dev>
In-Reply-To: <84117@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#issuecomment-618764681
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it is tracking a different branch than master, there should be a comment, since unstable generally refers to the default branch in the repo.

The build system is a tad weird. You have yuzu-emu/yuzu, which is their main repository but it's not really usable. They assert on essentially everything, which crashes the emulator. yuzu-emu/yuzu-mainline ignores this, as well as other changes which arent deemed to be fitting in their main repository but are useful to the end user. So we are using master, just from a different repository.

What i did to test system libraries locally is manually cloning yuzu-emu/yuzu-mainline, and
removing `-Werror=conversion` from `src/video_core/CMakeLists.txt` which allowed it to build. After that i just added `pkgconfig` and said libraries as both `nativeBuildInputs` and `buildInputs` respectively. That seems to be working well.
