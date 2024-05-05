From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: `steamlink`
Date: Sun, 05 May 2024 10:11:15 +0000
Message-ID: <77026.c2094737287@nixpkgs.nixlore.dev>
In-Reply-To: <77026@nixpkgs.nixlore.dev>
References: <77026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77026#issuecomment-2094737287
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any way this situation could be improved today? Or it will still stay as a won't fix

Still the same, they are still using an very old qt version with a gigantic patch.

> I don't understand why are you pointing at beta versions?

That's just the default branch of the repo. Same situation in the stable tag shipped.

> Maybe this solution would be a good compromise in case, we want to avoid having to override qt with patches : https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=steamlink
>
> But I'm not sure if it's easily doable in Nix/

We can do that but for what? If we just download the flatpak, unpack it, fix it up with lots of ductape, unset all QT variables which might leak in from eg Plasma, then we might ad well use the flatpak.
