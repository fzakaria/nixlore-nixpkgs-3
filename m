From: "mikefaille" <mikefaille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between gotools and coreutils
Date: Thu, 16 Nov 2017 01:10:38 +0000
Message-ID: <31708.c344782709@nixpkgs.nixlore.dev>
In-Reply-To: <31708@nixpkgs.nixlore.dev>
References: <31708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31708#issuecomment-344782709
X-GitHub-Login: mikefaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin  Got it. 
`link` from gotools is already provided from `go tool link`. https://golang.org/cmd/link/ I really think that `go` toolchain won't use `link` directly. (base on centos/fedora/debian gotools packaging and how we can use `link` from `go tool` command). Note : `go tool link` cmd work on nixos 17.09. By deleting `link` command from gotools package we can use both `link` from coreutils and `go tool link` from gotools in the same nix-shell.
