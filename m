From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE 5 applications are slow
Date: Thu, 22 Dec 2016 17:58:01 +0000
Message-ID: <21345.c268854779@nixpkgs.nixlore.dev>
In-Reply-To: <21345@nixpkgs.nixlore.dev>
References: <21345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21345#issuecomment-268854779
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This way you can re-wrap packages endlessly:

Not quite; each additional wrapper adds another level of symlink indirection! But your point is well taken: because Nix is not typed, we can essentially overload `kdeWrapper :: [Package] -> Package` with `kdeWrapper :: Package -> Package`.
