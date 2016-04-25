From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pws: Init at 1.0.6
Date: Mon, 25 Apr 2016 01:42:04 +0000
Message-ID: <14963.c214088326@nixpkgs.nixlore.dev>
In-Reply-To: <14963@nixpkgs.nixlore.dev>
References: <14963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14963#issuecomment-214088326
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@swistak35 the `nox` step is most likely redundant here; adding a new package shouldn't affect other packages.

The purpose of building in a sandbox is to identify implicit assumptions about the build environment. If you're using `nix-daemon` (e.g., on NixOS), passing `build-use-sandbox` via `nix-build` is ignored, afaik.
