From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: golint: go: cannot find GOROOT directory: /nix/store/eeeee(...)e-go-1.11/share/go
Date: Thu, 22 Nov 2018 11:55:05 +0000
Message-ID: <50907.c441007485@nixpkgs.nixlore.dev>
In-Reply-To: <50907@nixpkgs.nixlore.dev>
References: <50907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50907#issuecomment-441007485
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildGoPackage` removes references to the compiler on purpose unless an `allowGoReference=true;` is specified: 
https://github.com/snyh/nixpkgs/blob/f30dd71a388b327102a8bbc628aed1b04488e44d/pkgs/development/go-modules/generic/default.nix#L29-L31

Otherwise, all go packages would depend on the compiler at runtime. If golint genuinely depends on the compiler, then you can make a PR enabling this option.
