From: "dvc94ch" <dvc94ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: System configuration
Date: Sun, 05 Jun 2016 23:19:31 +0000
Message-ID: <16000.c223844064@nixpkgs.nixlore.dev>
In-Reply-To: <16000@nixpkgs.nixlore.dev>
References: <16000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16000#issuecomment-223844064
X-GitHub-Login: dvc94ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe `nixos-option environment.shellInit` or `nixos-option programs.bash` suit your needs. To put it in an arbitrary location on the filesystem you'll have to add a mercurial client to the environment packages and a script. Why would you want it to be part of a nixos-rebuild switch?

Nixos is a complete system configuration management system. It isn't complete in the sense that you can configure user specific settings like desktop wallpapers.

Also if you want to put it in an arbitrary location on the filesystem, you are making imperative changes, which defeats the whole functional aspect, which is kind of the point.
