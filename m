From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.1
Date: Mon, 30 Nov 2026 13:39:44 +0000
Message-ID: <584562.c7280169737@nixpkgs.nixlore.dev>
In-Reply-To: <584562@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562#issuecomment-7280169737
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130133944.T3Tt0MLyAXg4oyA6VOTFyGEjNQ21OWRVgTuG8GjsOEU@z>

@mandeepsan Thanks for retesting!

I just added read-only access to Mesa’s packaged `drirc.d` directory. A VM test using nixGL-style driver discovery passed WebGL, and the `drirc.d` denial was gone. I left the `libgcc` metadata rule as-is since the denial didn’t prevent GPU painting or WebGL from working.

If you’re up for one last quick check, could you launch the new cached build with the same two wrappers and `LADYBIRD_SANDBOX_DEBUG=1`? I’d just like to confirm that the `drirc.d` refusal is gone and that `gpu_painting` still shows as **Enabled** in `about:support`. No need to send the full log unless something fails.
