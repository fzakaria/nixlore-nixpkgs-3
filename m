From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdc: init at 9.3.0
Date: Wed, 25 Sep 2019 19:31:28 +0000
Message-ID: <69144.c535176453@nixpkgs.nixlore.dev>
In-Reply-To: <69144@nixpkgs.nixlore.dev>
References: <69144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69144#issuecomment-535176453
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I've made some progress:

* I still don't know what causes libtool to misbehave in parallel, but I've forced libphobos to be built with `-j1`, so that's at least a working workaround that doesn't slow down the rest of the build.
* The nixpkgs wrappers for gcc introduce the `-idirafter` flag, which is not accepted by gdc. It looks like this causes the check for the '-fPIC' flag to fail, and the flag to be dropped. This is the cause of the linker error for the shared libs. I've hacked around for a bit and got rid of the flag at the point of the check, so libphobos now builds correctly (but still with a bunch of warnings).
* I've added some nix code to generate a wrapper for gdc, like the ones that are generated for the rest of the GNU compiler family.

With these changes I can now build gdc + libraries and I've successfully built the example on the dlang.org front page from a nix shell.

Does anyone know of a nicer way to get rid of the `-idirafter` flag, that would help a lot in cleaning up this PR.

Maybe @ThomasMader has some pointers?
