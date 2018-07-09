From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is it possible to add / mount writable directory to package?
Date: Mon, 09 Jul 2018 22:20:58 +0000
Message-ID: <43251.c403638799@nixpkgs.nixlore.dev>
In-Reply-To: <43251@nixpkgs.nixlore.dev>
References: <43251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43251#issuecomment-403638799
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/nix/store` is read only. (AFAIK Nix removes write permission when it finalizes a store path.) You should be able to hack around this by creating a symlink from your package that leads outside `/nix/store`, and edit that out of store location.

If VirtualBox can not install extensions because it tries to write into `/nix/store`, we may have to wrap it with a script that makes it write someplace else. (At the moment I can not test this. Are you saying that there is a problem with the way VirtualBox is packaged, and this problem exists in the unstable channel and does not exist in 18.03?)
