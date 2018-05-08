From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: fix vim plugin patch phase
Date: Tue, 08 May 2018 07:53:22 +0000
Message-ID: <40136.c387317003@nixpkgs.nixlore.dev>
In-Reply-To: <40136@nixpkgs.nixlore.dev>
References: <40136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40136#issuecomment-387317003
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem here is that buildGoPackage puts source code into $out. Usually we only care about $bin for go packages.
