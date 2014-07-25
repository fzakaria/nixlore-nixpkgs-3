From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add uim: A multilingual input method framework.
Date: Fri, 25 Jul 2014 15:35:39 +0000
Message-ID: <2450.c50165922@nixpkgs.nixlore.dev>
In-Reply-To: <2450@nixpkgs.nixlore.dev>
References: <2450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2450#issuecomment-50165922
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman There are 73 packages wrapping the executables (`ag 'GDK_PIXBUF_MODULE_FILE' -G '.*\.nix' pkgs/applications/ pkgs/desktops/ -l | wc -l`). On the contrary, there are 267 packages using GTK+ (`ag '\bgtk\b' -G '.*\.nix' pkgs/applications/ pkgs/desktops/ -l | wc -l`). Wrapping them all would not be a simple task. We also have to ensure new packages wraps them correctly (this would be error prone since the majority of users doesn't use input methods at all). We would at least need some helpers to wrap the executable in some easy way.
