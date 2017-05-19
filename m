From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtwebkit contains a forbidden reference to /tmp/nix-build-qtwebkit-5.6.2.drv-0
Date: Fri, 19 May 2017 15:57:37 +0000
Message-ID: <25585.c302742116@nixpkgs.nixlore.dev>
In-Reply-To: <25585@nixpkgs.nixlore.dev>
References: <25585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25585#issuecomment-302742116
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Qt setup hook removes these references from the RPATH of other Qt-based packages. If that's not happening for `qtwebkit`, it indicates that it's packaged incorrectly.
