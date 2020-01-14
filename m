From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs-platform: 6.2.1 -> 7.0.1
Date: Tue, 14 Jan 2020 19:22:51 +0000
Message-ID: <76104.c574331322@nixpkgs.nixlore.dev>
In-Reply-To: <76104@nixpkgs.nixlore.dev>
References: <76104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76104#issuecomment-574331322
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Updates

- As recommended by @bobzhang we're now using BS' fork of ninja
- As it seems difficult to fix and debug aarch build failure it's now blacklisted
- After some consideration I've decided to for now just simply update existing `bs-platform` attribute.

## Details

### ARM removal
I have no idea why the aarch64 build fails or how to debug it. I've [opened issue](https://github.com/BuckleScript/bucklescript/issues/4091). The only suggestion so far is that build runs out of memory.

### No buckleScriptPackages.bs-platform-6
After giving it a bit more thought I think we should stick to simple variant of supporting of just a single version of bs-platform as part of nixpkgs. Users who need more control can use [this project](https://github.com/turboMaCk/bs-platform.nix). I believe we need to understand the usecases more before we commit to maintaining more builds in nixpkgs.
