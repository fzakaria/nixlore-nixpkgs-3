From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] heroic-unwrapped: 2.22.4 -> 3.0.0-beta.3, add Darwin support
Date: Sun, 20 Dec 2026 22:47:34 +0000
Message-ID: <593389.c7896089880@nixpkgs.nixlore.dev>
In-Reply-To: <593389@nixpkgs.nixlore.dev>
References: <593389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593389#issuecomment-7896089880
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220224734.IpFfcGY1dlU8fJp7rxInUBATcj3vWWSD3Cz0LOi3FnY@z>

It seems nixpkgs-review-gha is failing due to the Electron sandbox during versionCheckHook. It only fails where unprivileged user namespaces are blocked (GHA's Ubuntu 24.04 runners, some hardened systems), so it should be fine on Hydra.

 I could only reproduce it by blocking user namespaces on purpose.

So we have three options: 

1. disable the sandbox only for the version check (tested, but no other package does that AFAIK)
2. leave it as-is and accept that GHA reviews will fail 
3. drop versionCheckHook for Heroic (only teams-for-linux among Electron packages uses it, and it probably fails on GHA too)

Edit: we already skip the versionCheckHook on darwin because it aborts, different issue though. I'm fine either way, but if we skip the versionCheckHook we can remove the `doInstallCheck = stdenv.hostPlatform.isLinux;` line too.
