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

Thanks for the ping! I rebased this PR onto master and marked it ready for review. On x86_64-linux, I reproduced the `PT_LOAD` overlap with `patchelf 0.19.2`. With master’s `0.15.2`, both Bun 1.4.5 and the executable produced by `bun build --compile` passed `formatelf`. The executable ran successfully, and Bun loaded a native Node-API addon with `LD_LIBRARY_PATH` unset.
