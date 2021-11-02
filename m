From: "iwanders" <iwanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: qt + glx broken / segfault / "Could not initialize GLX"
Date: Tue, 02 Nov 2021 14:25:49 +0000
Message-ID: <85866.c957692480@nixpkgs.nixlore.dev>
In-Reply-To: <85866@nixpkgs.nixlore.dev>
References: <85866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85866#issuecomment-957692480
X-GitHub-Login: iwanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to follow up on @mikepurvis 's comment. We solved our issues by properly wrapping the Qt applications with [wrapQtAppsHook](https://nixos.org/manual/nixpkgs/stable/#qt-runtime-dependencies). To resolve the segmentation faults when the OpenGL context is being created we are using [nixGL](https://github.com/guibou/nixGL). These segmentation faults seem to be only a problem on non-NixOS systems, where the binaries from the nix store don't have access to the libraries installed by the graphics card drivers of the operating system (in our case the libs installed by the Nvidia driver).
