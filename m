From: "0paIescent" <0paIescent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: expose the neovim-unwrapped manpage
Date: Mon, 18 May 2020 16:05:20 +0000
Message-ID: <87929.c630281795@nixpkgs.nixlore.dev>
In-Reply-To: <87929@nixpkgs.nixlore.dev>
References: <87929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87929#issuecomment-630281795
X-GitHub-Login: 0paIescent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it'll be wrapped twice, but the arguments passed to the first wrap will be propagated up to the final binary. I don't really see a clean way to only wrap once without another `optionalString`, I feel like that would clutter up the `postBuild`.
