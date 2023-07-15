From: "stuv" <stuv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netsurf: broken functionality
Date: Sat, 15 Jul 2023 11:09:35 +0000
Message-ID: <54506.c1636737383@nixpkgs.nixlore.dev>
In-Reply-To: <54506@nixpkgs.nixlore.dev>
References: <54506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54506#issuecomment-1636737383
X-GitHub-Login: stuv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@S-NA This unfortunately still gave me the same error, but perhaps I didn't set the environment variable right.

nix repl:
NIX_CFLAGS_COMPILE = "-fcommon"
:l <nixpkgs>
:b netsurf.browser.override { uilib="framebuffer"; }

The error mentions certain fonts specifically, not sure what is up with that.

Thanks for the pointer though!
