From: "ewok-old" <ewok-old@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: init at 1.5.13
Date: Tue, 05 Jan 2021 11:52:36 +0000
Message-ID: <83434.c754589927@nixpkgs.nixlore.dev>
In-Reply-To: <83434@nixpkgs.nixlore.dev>
References: <83434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83434#issuecomment-754589927
X-GitHub-Login: ewok-old
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I didn't test Webdav to be honest as I prefer fuse. Do you consider this a blocker?
> > i myself don't care much, as long as my files are mounted in readable form, but i've used cryptomator on both windows and mac and it uses webdav by default there.
> 
> i mean some users might want that, but not really sure. and as cryptomator is a gui app (please correct me if not), i think we need to support full features in the interface.

@bachp @ivankovnatsky 

Webdav works itself but Cryptomator requires 'gio'(part of glib package) to mount it.
To fix this we need to add glib to library path as it done here https://github.com/ewok/nixpkgs/blob/d29508912b228a87c9da1cd2355acd7a6f279661/pkgs/tools/security/cryptomator/default.nix#L81
