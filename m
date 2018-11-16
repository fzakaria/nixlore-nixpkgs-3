From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] niftyreg: init at 1.3.9; niftyseg: init at 1.0.0
Date: Fri, 16 Nov 2018 12:15:43 +0000
Message-ID: <50434.c439375884@nixpkgs.nixlore.dev>
In-Reply-To: <50434@nixpkgs.nixlore.dev>
References: <50434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50434#issuecomment-439375884
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to support aarch64 (tries to use `emmintrin.h`, SSE2 intrinsics i.e. x86-specific), so `meta.platforms` should probably be set to `["x86_64-linux"]` rather than platforms.linux. Other than that, LGTM!
