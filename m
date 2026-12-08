From: "giomf" <giomf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mitos: init at 0.4.0
Date: Tue, 08 Dec 2026 08:54:23 +0000
Message-ID: <576743.c7511539601@nixpkgs.nixlore.dev>
In-Reply-To: <576743@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743#issuecomment-7511539601
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208085423.zU2DOXuOefZvAGiWVE9GNpuiYQxdmb7POx9r2tzuMt8@z>

Thanks @inomish, that upstream PR was exactly it. Newer GCC (16.x in nixpkgs) miscompiles the htmlx scanner, which upstream's GCC 11 release builds don't hit. I now build tree-sitter-svelte with `-fno-strict-aliasing` instead of switching to the fork. Could you test the updated PR?
