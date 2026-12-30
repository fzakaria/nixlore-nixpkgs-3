From: "shahzadp" <shahzadp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-tools: RPATH XCB/X11/wayland for vkcube dlopen
Date: Wed, 30 Dec 2026 15:14:02 +0000
Message-ID: <589648.c8225313792@nixpkgs.nixlore.dev>
In-Reply-To: <589648@nixpkgs.nixlore.dev>
References: <589648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589648#issuecomment-8225313792
X-GitHub-Login: shahzadp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ilkecan thanks for catching the Darwin break — adding wayland unconditionally to libraryPath was wrong, since wayland is Linux-only. Pushed 72f1c3ee5 which guards libx11/libxcb/wayland with stdenv.hostPlatform.isLinux; evaluation now succeeds on both x86_64-linux and aarch64-darwin.

Your #605492 looks like a more complete fix (vkcubepp, mock driver test), so feel free to supersede this PR with it if you prefer.
