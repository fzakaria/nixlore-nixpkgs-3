From: "stepcut" <stepcut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithPackages fails for ghcjs-ng
Date: Tue, 19 Jun 2018 14:08:18 +0000
Message-ID: <42032.c398411928@nixpkgs.nixlore.dev>
In-Reply-To: <42032@nixpkgs.nixlore.dev>
References: <42032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42032#issuecomment-398411928
X-GitHub-Login: stepcut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the reason you see that is that this patch gets `ghcjs` to see the `base` and `deepseq` libraries that are in `/libexec` but now ghcjs does not see the `dlist` library that is in `/lib`.

I can not explain why some libraries are in `/libexec` and others are in `/lib`. Under ghc and older ghcjs I believe all the libraries were in one single location.
