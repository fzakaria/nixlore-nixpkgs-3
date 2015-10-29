From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] digikam: improvements
Date: Thu, 29 Oct 2015 12:32:36 +0000
Message-ID: <10219.c152164114@nixpkgs.nixlore.dev>
In-Reply-To: <10219@nixpkgs.nixlore.dev>
References: <10219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10219#issuecomment-152164114
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat It's probably not hard to patch out, but it also doesn't matter as much for KDE 5. In KDE 4, the sycoca database tracks available plugins and services; there are many more of the former than the latter. In KDE 5, it only seems to track services; plugins are resolved by looking at `QT_PLUGIN_PATH` (automated through a `setupHook`). As long as the required services are in `propagatedUserEnvPkgs` and `kbuildsycoca5` is available (again, automated through a `setupHook`), everything will work at runtime. Yes, immutable-sycoca would be ideal, but as long as everything actually works, it's not a priority for me.
