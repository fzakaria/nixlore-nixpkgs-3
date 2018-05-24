From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-kde-qt: Store downloaded files directly in nix/store
Date: Thu, 24 May 2018 20:30:06 +0000
Message-ID: <40987.c391849242@nixpkgs.nixlore.dev>
In-Reply-To: <40987@nixpkgs.nixlore.dev>
References: <40987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40987#issuecomment-391849242
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An older version of the script did this, but it turned out not to be a good idea. It is possible to generate URLs with the script that nobody else can download. If we store the pre-fetched files, then whoever is running the update script will not realize the problem. I have myself uploaded broken updates this way. Is there some way we can address this problem while also storing the pre-fetched files?
