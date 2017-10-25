From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 5.11.1 shows black screen after login through sddm
Date: Wed, 25 Oct 2017 15:54:19 +0000
Message-ID: <30789.c339378300@nixpkgs.nixlore.dev>
In-Reply-To: <30789@nixpkgs.nixlore.dev>
References: <30789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30789#issuecomment-339378300
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a fix for myself: I had some packages installed in my profile (installed with nix-env). Some of them were referring to Qt libraries and those weren't upgraded when the system KDE was upgraded. Thus, under my profile, there were two different versions of Qt available (both for KDE and for my profile packages) and this caused KDE to fail. To fix it, I just uninstalled all packages in my profile (`nix-env -e '.*'`). But probably it's sufficient to upgrade them, or at least just remove those that refer to the older Qt version.
