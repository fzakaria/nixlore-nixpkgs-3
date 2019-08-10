From: "lightbulbjim" <lightbulbjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapid-photo-downloader: fix QT wrapping
Date: Sat, 10 Aug 2019 11:34:34 +0000
Message-ID: <66322.c520141893@nixpkgs.nixlore.dev>
In-Reply-To: <66322@nixpkgs.nixlore.dev>
References: <66322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66322#issuecomment-520141893
X-GitHub-Login: lightbulbjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can avoid the double wrapping safely by doing this instead:
> 
> add
> 
> ```
>  "\${qtWrapperArgs[@]}"
> ```
> 
> to `makeWrapperArgs`. That way the wrapper that `buildPythonApplication` creates will have all the arguments from qt's setup hook.

Nifty! I was just trying to do this on another similar package but it was failing because I wasn't escaping the sigil. Thanks!

> Also you don't need to include `wrapQtAppsHook` when using `mkDerivationWith` since it'll include it automatically.

Yeah, I just found some docs I hadn't seen before which explained this. Then looking at the source it's starting to make sense. The names were confusing me (eg it wasn't immediately obvious that `mkDerivationWith` is a QT specific thing just from its name).

Anyway, updated and it looks much cleaner now. Thanks for the pointers.
