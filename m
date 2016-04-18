From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages: remove kernelHeaders
Date: Mon, 18 Apr 2016 02:37:51 +0000
Message-ID: <14784.c211161960@nixpkgs.nixlore.dev>
In-Reply-To: <14784@nixpkgs.nixlore.dev>
References: <14784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14784#issuecomment-211161960
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the API does change in the sense that new kernel versions can add new stuff. Say, if I right now wanted to use say, `PTRACE_O_SUSPEND_SECCOMP` (taken from https://lwn.net/Articles/656731/) in my program I'd need `linuxPackages_4_4.kernelHeaders` (or newer) in `buildInputs` to use it.

However, that does have the drawback that if the 4.4 kernel in nixpkgs gets stable/security updates, my program would need to be recompiled for no good reason... so really only suitable for lazy people and/or out-of-nixpkgs packages, I'd guess. The "proper" way would be add a `linuxHeaders_4_4` (note: a top-level attribute, not inside `linuxPackages`) alongside the one we currently have (seems to be `linuxHeaders_3_18`).
