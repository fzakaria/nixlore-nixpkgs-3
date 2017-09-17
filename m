From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmd & ldc: Fix bootstrap dmd to build with sandboxing of nixUnstable and fix dmd to build on Darwin; Disable check phases of dmd and ldc because of sandboxing problem
Date: Sun, 17 Sep 2017 07:29:14 +0000
Message-ID: <29469.c330026732@nixpkgs.nixlore.dev>
In-Reply-To: <29469@nixpkgs.nixlore.dev>
References: <29469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29469#issuecomment-330026732
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, nix sandboxing has no idea about phases – it just invokes the builder which can do anything. It's a matter of nixpkgs that we typically use bash with the stdenv scripts that do the phases.
> 
> gethostbyaddr: I'm afraid it's not clear to me from the documentation whether the function is supposed to try getting some name for the address. That might as simple as missing /etc/hosts with 127.0.0.1 localhost \n ::1 localhost.

The socket unittest of phobos is doing more than just this localhost test. That's also the reason I saw no point in trying to dig deeper for now because it clearly shows that check phase isn't what I need it to be.
I could be wrong but right now it looks as if the check phase should be run in it's own sandbox. Preventing it from doing any changes on the build or anything else. It only has permissions to modify state inside a check phase directory/chroot and can't break out of it. But it has read permissions on the build. Could also be a copy inside the new chroot environment. The sandbox environment should provide a standard environment which does not restrict at all to be able to run all possible tests.
Has somebody already had this idea or is there some problem I don't see right now?
