From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE4 libraries duplication/inconsistency
Date: Sun, 22 Mar 2015 17:57:19 +0000
Message-ID: <6883.c84667193@nixpkgs.nixlore.dev>
In-Reply-To: <6883@nixpkgs.nixlore.dev>
References: <6883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6883#issuecomment-84667193
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that CMake flag was not supposed to change KDEHOME for KDE 4 applications. `$HOME/.kde5` is supposed to be used for KDE 5 applications, and `$HOME/.kde` for KDE 4 applications. I did this intentionally so that the KDE 5 configuration wouldn't clobber existing KDE 4 things. But now that I look at it, KDE 5 applications are using the XDG-compliant `$HOME/.config` path. I suppose that means it's safe to use `$HOME/.kde` for KDEHOME everywhere.

Thanks for tracking that down! Sorry, I didn't realize GitHub wouldn't let you re-open closed issues. That seems strange.
