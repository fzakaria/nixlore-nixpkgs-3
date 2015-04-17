From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Preview: Emacs enhancements
Date: Fri, 17 Apr 2015 22:07:04 +0000
Message-ID: <7431.c94085883@nixpkgs.nixlore.dev>
In-Reply-To: <7431@nixpkgs.nixlore.dev>
References: <7431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7431#issuecomment-94085883
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I find MELPA unstable very useful because a lot of emacs packages don't have a stable version. There are about 1400 packages without a declared version number, that's more than the half

I think there's a way I can keep everyone happy here. I can give each repository a priority in the updater, such that packages from stable repositories are chosen over packages from unstable repositories regardless of their version. If a package is in both stable and unstable MELPA, we would take the stable version; otherwise, we would take the unstable version. I think the packages without stable versions are not updated very often, so there isn't too much version churn to keep up with. @geerds @the-kenny Would this satisfy both of you?
