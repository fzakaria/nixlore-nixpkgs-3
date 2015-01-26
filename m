From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: *.drv is not valid
Date: Mon, 26 Jan 2015 22:28:26 +0000
Message-ID: <5996.c71552172@nixpkgs.nixlore.dev>
In-Reply-To: <5996@nixpkgs.nixlore.dev>
References: <5996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5996#issuecomment-71552172
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you do `"${pkgs.path}/bla"`, it will cause Nixpkgs to be copied to the Nix store. As a workaround, you can say `"${builtins.toString pkgs.path}/bla"` instead. However, there is really no reason to use `pkgs.path` inside Nixpkgs itself since you can use a relative path.
