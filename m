From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regressions due to patchelf: 0.9 -> 0.10
Date: Sun, 22 Sep 2019 08:02:26 +0000
Message-ID: <69213.c533859133@nixpkgs.nixlore.dev>
In-Reply-To: <69213@nixpkgs.nixlore.dev>
References: <69213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69213#issuecomment-533859133
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vscode`: the wrapping is the same, but binary gets corrupted by patchelf: https://github.com/NixOS/patchelf/issues/170#issuecomment-533856950  I find it likely that both regressions (and probably more) were caused by these.

For now I downgraded the default patchelf in 4e5b46505, so that we can immediately start integrating the rest of staging-next (security fixes, in particular).
