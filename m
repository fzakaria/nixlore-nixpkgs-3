From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] New Fontconfig NixOS module, with fontconfig-ultimate
Date: Fri, 05 Dec 2014 16:17:46 +0000
Message-ID: <5194.c65812521@nixpkgs.nixlore.dev>
In-Reply-To: <5194@nixpkgs.nixlore.dev>
References: <5194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5194#issuecomment-65812521
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Changing that file should fortunately cause almost no rebuilds.)

That was true when `makeFontsConf` was called from the NixOS module, but as of 2.11 it's called from the `postInstall` phase for fontconfig. Won't that cause a mass rebuild?
