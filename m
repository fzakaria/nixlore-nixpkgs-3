From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia module: set LD_LIBRARY_PATH
Date: Mon, 02 Sep 2019 16:33:41 +0000
Message-ID: <67893.c527200595@nixpkgs.nixlore.dev>
In-Reply-To: <67893@nixpkgs.nixlore.dev>
References: <67893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67893#issuecomment-527200595
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was done in https://github.com/NixOS/nixpkgs/commit/370d3af0c40c30f1dad763c35a2db637f70e6176 for #11434, but I don't fully understand the rationale.

"Currently Mesa and NVidia drivers don't set `setLdLibraryPath` because they work with libglvnd and do not override libraries" - I believe this is referring to GL calls going through libglvnd and thus not needing `LD_LIBRARY_PATH` for just GL functionality.

I believe https://github.com/NixOS/nixpkgs/issues/11434#issuecomment-494928821 references some specific problem that this change solved ("any program that links to one of these libraries will load the one from the AMD drivers. This can result in horrible breakage") but I don't know the details, maybe @ambrop72 can clarify?
