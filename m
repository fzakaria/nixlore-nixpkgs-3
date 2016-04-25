From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre does not build
Date: Mon, 25 Apr 2016 18:10:38 +0000
Message-ID: <14938.c214466269@nixpkgs.nixlore.dev>
In-Reply-To: <14938@nixpkgs.nixlore.dev>
References: <14938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14938#issuecomment-214466269
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat No, so you need `dontUseQmakeConfigure = true`. According to Hydra, the builder is calling `qmake` at some point, so it needs to be set up.
