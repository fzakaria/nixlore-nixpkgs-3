From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add NixOS modules search logic into libkmod
Date: Mon, 15 Aug 2016 15:10:47 +0000
Message-ID: <17738.c239827942@nixpkgs.nixlore.dev>
In-Reply-To: <17738@nixpkgs.nixlore.dev>
References: <17738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17738#issuecomment-239827942
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't had time to look through all of the recent comments yet, but just realized that instead of modifying kmod we could have the activation script create a directory with the union of `/run/booted-system` modules and `/run/current-system` modules and just always point kmod there, instead of having two directories to look at.
