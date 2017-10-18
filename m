From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: 5.9.1 -> 5.9.2
Date: Wed, 18 Oct 2017 18:05:06 +0000
Message-ID: <30255.c337678042@nixpkgs.nixlore.dev>
In-Reply-To: <30255@nixpkgs.nixlore.dev>
References: <30255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30255#issuecomment-337678042
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This problem is not caused by "mixing Qt 5.9.2 and QtWebkit 5.9.1" because our QtWebkit 5.9.1 is compiled against Qt 5.9.2. QtWebkit is not a part of Qt anymore, so the QtWebkit version number has nothing to do with the Qt version number whatsoever. Instead, this is a common issue on NixOS caused by having outdated packages in your user or system environment. (Check `nix-env -q`.) If the problem persists after you update your environments, please open a separate issue.
