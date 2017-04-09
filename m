From: "lverns" <lverns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 0.98.110 -> 1.1.135
Date: Sun, 09 Apr 2017 04:49:06 +0000
Message-ID: <24615.c292763976@nixpkgs.nixlore.dev>
In-Reply-To: <24615@nixpkgs.nixlore.dev>
References: <24615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24615#issuecomment-292763976
X-GitHub-Login: lverns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lukego feel free to cherrypick https://github.com/lverns/nixpkgs/commit/25fdd35bc5c6f8847e6ce9bc961a330a1ac9d2cd. It solves the `pandoc` problem, but then fails at getting `rmarkdown` (and presumably `rsconnect` will be the next issue).

I would take a look at `dependencies/common/install-packages` to figure out how to get `rmarkdown` in a place where the Rstudio build process can find it.
