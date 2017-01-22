From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME should probably add gtk to systemPackages, or else hicolor icons are missing
Date: Sun, 22 Jan 2017 20:16:06 +0000
Message-ID: <20874.c274355897@nixpkgs.nixlore.dev>
In-Reply-To: <20874@nixpkgs.nixlore.dev>
References: <20874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20874#issuecomment-274355897
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, no. The problem is a regression due to multiple-output.

```gtk-update-icon-cache``` used to be in the ```gtk3``` package, but is now in ```gtk3.dev```. (The GNOME desktop module ensures that "gtk3" goes into ```environment.systemPackages```, so we just have to fix that multiple-outputs thing. AFAIK, binaries shouldn't be in .dev.)

cc @vcunat
