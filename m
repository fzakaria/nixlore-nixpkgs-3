From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt4 build fails during installPhase [Darwin]
Date: Fri, 29 Sep 2017 15:14:09 +0000
Message-ID: <28385.c333154378@nixpkgs.nixlore.dev>
In-Reply-To: <28385@nixpkgs.nixlore.dev>
References: <28385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28385#issuecomment-333154378
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat No worries; I edited you in way after creating this issue, since you were mentioned in the build definition (in case you had seen a similar issue on Linux).

The installPhase seems to be deleting the framework (QtCore.framework/Contents/QtCore) before it gets copied, based on the fact that it is left on the system (nix-build ... -K) when the installPhase is shimmed. Now that I think about it I can probably add a postConfigure hook to remove the offending line.
