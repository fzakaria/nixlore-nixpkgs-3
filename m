From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pass platform specific find flags for executables (needed by darwin)
Date: Sat, 05 Sep 2015 17:35:45 +0000
Message-ID: <9667.c137979736@nixpkgs.nixlore.dev>
In-Reply-To: <9667@nixpkgs.nixlore.dev>
References: <9667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9667#issuecomment-137979736
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this only affects a single phase of darwin bootstrapping, and only `patch-shebangs.sh` is the problem, maybe we could add as a temporary 'hack' `dontPatchShebangs=1` to that particular bootstrapping phase (and perhaps do the patching manually) to avoid a rebuild on Linux?
