From: "freeman42x" <freeman42x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: glXChooseVisual failed
Date: Tue, 21 Apr 2020 04:09:06 +0000
Message-ID: <47932.c616939676@nixpkgs.nixlore.dev>
In-Reply-To: <47932@nixpkgs.nixlore.dev>
References: <47932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47932#issuecomment-616939676
X-GitHub-Login: freeman42x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What worked was setting: `hardware.opengl.driSupport32Bit = true;` inside `configuration.nix` and rebuilding as mentioned above.

Deleting: `~/.local/share/Steam` did not fix the issue.
I do know that Steam used to work before on NixOS 19.03 and I did upgrade to NixOS 20.03 Beta so it is possible that some OS or NVidia driver update broke it.
