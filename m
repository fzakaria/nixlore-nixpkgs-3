From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add NixOS modules search logic into libkmod
Date: Mon, 15 Aug 2016 15:07:10 +0000
Message-ID: <17738.c239826930@nixpkgs.nixlore.dev>
In-Reply-To: <17738@nixpkgs.nixlore.dev>
References: <17738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17738#issuecomment-239826930
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some thoughts, I propose to take my old patch (with hardcoded array of paths and `MODULE_DIR` as an override mechanism), but remove NixOS directories from it. Try to upstream it (as it's generic) and also make a distro-specific patch to add our directories. This way we both (hopefully) upstream majority of the code and don't require people to set `MODULE_DIR(S)` everywhere. I want this instead of current patch with `MODULE_DIRS` because if we decide (and I argue that's a good idea after all) to compile our NixOS-specific paths in, then the ability to search several directories via environment variable is redundant.
