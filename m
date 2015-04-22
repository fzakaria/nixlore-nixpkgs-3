From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Preview: Emacs enhancements
Date: Wed, 22 Apr 2015 14:07:17 +0000
Message-ID: <7431.c95191993@nixpkgs.nixlore.dev>
In-Reply-To: <7431@nixpkgs.nixlore.dev>
References: <7431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7431#issuecomment-95191993
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In case it's an issue, I should mention that we don't keep old versions currently. We'd like to start keeping just a few old versions.

That won't be a problem for us. Originally, I was just reading `packages/archive-contents` for all of the package archives. Then it would have been a problem, but when I realized that only ELPA keeps old versions, I abandoned that plan. It's probably better that we get packages from the original source anyway--we have a 12 month support cycle, and I don't expect any server to keep old packages that long.

> I think many MELPA Stable users also have MELPA enabled, so that they can explicitly install "stable" packages on a package-by-package basis, while still having all the dependencies available for installation.

Right, there was some user feedback about that when I planned to just track MELPA Stable. My plan now is to use all the recipes, keeping stable versions where there is one and falling back to unstable versions when there isn't. We will be keeping our own snapshots, so I don't think there's a problem tracking unstable versions, but it would have been difficult to track daily snapshots from MELPA.

> Regarding this effort in general (which I applaud!), I should point out that sometimes packages get removed from MELPA or even renamed. Not sure what impact that is likely to have on you. (Renaming is tracked via :old-names in the corresponding recipes.)

I don't think this will impact us much. It's no problem to have many names refer to the same package (the current name and all of `:old-names`). If a package is removed from MELPA, we can always add it back to Nixpkgs manually if there is demand for it, but I imagine packages are removed for good reason. There are already several packages that we must maintain manually, anyway. (Usually because they must be kept in-sync with some dependency, like `ghc-mod`.)
