From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: avoid pulling livekit-libwebrtc.dev into the runtime closure
Date: Mon, 21 Dec 2026 08:10:58 +0000
Message-ID: <604983.c7905836370@nixpkgs.nixlore.dev>
In-Reply-To: <604983@nixpkgs.nixlore.dev>
References: <604983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604983#issuecomment-7905836370
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221081058.O5K1AHi6QFy8OlfAoIRwxLvFFqfl6GK-0fh1JLU3xHY@z>

They are not, and in fact this supposed "cleanup" (2256f2032cf3ddcccb3b2aeb832d52a49cd1189d) makes it look super ugly and hard to read. The theoretical benefit of not causing a build invalidation when changing the comments is negligible and not worth the now introduced hardship on the reader of the code.

Edit to clarify: by ugly and hard to read, I specifically mean splitting a block string into multiple concatenated strings for no other purpose than moving the comments from the build-time shell script into the evaluated Nix code. I'm impartial about their placement other than that.
