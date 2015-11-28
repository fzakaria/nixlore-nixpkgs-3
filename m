From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress: add phoebus
Date: Sat, 28 Nov 2015 05:18:47 +0000
Message-ID: <11301.c160249336@nixpkgs.nixlore.dev>
In-Reply-To: <11301@nixpkgs.nixlore.dev>
References: <11301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11301#issuecomment-160249336
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga I did try to write it to try and minimize the work required for adding another theme. I made it as generic as I could, comfortably. Until I or someone else adds another theme, I'm not sure which parts would be duplicate yet.

Given that, the most likely, potential items that I could see being duplicated:
- `phoebusThemeEnabled`
- the `src` setting, where we optionally add `srcs.phoebusTheme`
- `phoebusSourceRoot` since it is tied to `srcs.phoebusTheme`
- the optional bit at the end of `installPhase`

Really it all stems from `srcs.phoebusTheme`. We could have a more generic `srcs.theme` instead, so I'll go for that, and we can be hopeful that the next theme requires the same installation process. Looking at the installation code again, it does seem fairly generic, so we might be pretty safe doing this.
