From: "mirdukkkkk" <mirdukkkkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: add libstdc++ runtime dependency
Date: Mon, 21 Dec 2026 02:53:25 +0000
Message-ID: <581856.c7900022644@nixpkgs.nixlore.dev>
In-Reply-To: <581856@nixpkgs.nixlore.dev>
References: <581856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581856#issuecomment-7900022644
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221025325.oJRtySb2zxdQ7OTRpOvgmX4ePuWL4maosexMAb_GBhE@z>

Thanks for the ping! I've rebased this PR onto master and marked it ready for review.

I retested Bun 1.4.5 on `x86_64-linux` and reproduced the `PT_LOAD` overlap with `patchelf 0.19.2` reported by @XYenon.

With `patchelf 0.19.3` from #582116, all checks passed:
1. No overlapping `PT_LOAD` segments.
2. `bun build --compile` produces a working executable that passes formatelf validation.
3. Native Node-API addons load successfully with `LD_LIBRARY_PATH` unset.

Since master still uses `patchelf 0.15.2`, which exhibits a separate `DT_STRTAB` validation issue, I'd suggest waiting for `0.19.3` to reach master before merging.
