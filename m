From: "thanegill" <thanegill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: platformio impure, causes glibc errors
Date: Thu, 24 Dec 2026 00:44:12 +0000
Message-ID: <175290.c8014947619@nixpkgs.nixlore.dev>
In-Reply-To: <175290@nixpkgs.nixlore.dev>
References: <175290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175290#issuecomment-8014947619
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this. This is no longer an issue.

Fixed since October 2023. PlatformIO `buildFHSEnv` had put `/usr/lib` in `LD_LIBRARY_PATH` (removed in #263201) so programs loaded the wrong glibc.

If this is still an issue for anyone please comment here.
