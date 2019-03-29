From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] appimage-run improvements
Date: Fri, 29 Mar 2019 12:50:31 +0000
Message-ID: <57169.c477986008@nixpkgs.nixlore.dev>
In-Reply-To: <57169@nixpkgs.nixlore.dev>
References: <57169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57169#issuecomment-477986008
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau It is fairly easy for users to add their own packages to appimage-run (`appimage-run.override { extraPkgs = p: with p; [ ... ]; }`, so I don't want to increase closure size to get a single AppImage working. Packages to be added should fulfill at least one of:

- Mentioned in official exclude list
- Used in more than one publicly available AppImage
- Already used in practically every desktop NixOS system, so addition would be free

The problem with adding every library on-demand is that it hurts people who want to just run well-behaved AppImages (and they can't do anything about it, since there currently is no way to remove packages), and packages could never be removed in the name of backwards-compatibility.

(That said, I didn't necessarily follow these rules for the initial list, I just copied it from the Steam chroot)
