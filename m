From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] palemoon: 27.9.4 -> 28.6.0.1, refactor
Date: Mon, 15 Jul 2019 08:45:30 +0000
Message-ID: <64499.c511319820@nixpkgs.nixlore.dev>
In-Reply-To: <64499@nixpkgs.nixlore.dev>
References: <64499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64499#issuecomment-511319820
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed gstreamer, as support for it it was deprecated and removed some updates ago.

Some other dependencies like nss should be unused because Pale Moon bundles specific versions of these. They should be replaceable with the system's versions of them, but upstream does not like that - especially not with official branding. Hence, I removed as many as I could identify so far. I haven't noticed any difference so far, so all seems to be well.

I've added ffmpeg and wrapped the final executable's LD_LIBRARY_PATH so it can access it. YouTube's HTML5 test page is happy and playback of 60Hz content works, but it's noticeably less smooth than Firefox'. I'll check if I can fix that.

---

I'll use this at home and comment on / fix any problems I might have, but so far it seems to work well. nix-build (with fetching deps and all) took 35 - 40mins on a system (VM) with 3 cores to run the build on.

I'd appreciate it if someone with the right permissions could kick off a build on @GrahamcOfBorg and adjust the timeout if neccessary :slightly_smiling_face:
