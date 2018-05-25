From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-kde-qt: Store downloaded files directly in nix/store
Date: Fri, 25 May 2018 13:04:53 +0000
Message-ID: <40987.c392051578@nixpkgs.nixlore.dev>
In-Reply-To: <40987@nixpkgs.nixlore.dev>
References: <40987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40987#issuecomment-392051578
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are the urls working for the same person twice? Or could we just check a second time that the url is valid?

Well, it's not really checking a second time, it's that with Nixpkgs' `mirror://` syntax, the URL used by the script is not necessarily the same as the URL used by Nix. If the download is cached in the store, the download is never made by Nix.
