From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmd & ldc: Fix bootstrap dmd to build with sandboxing of nixUnstable and fix dmd to build on Darwin; Disable check phases of dmd and ldc because of sandboxing problem
Date: Sun, 17 Sep 2017 06:26:59 +0000
Message-ID: <29469.c330024222@nixpkgs.nixlore.dev>
In-Reply-To: <29469@nixpkgs.nixlore.dev>
References: <29469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29469#issuecomment-330024222
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main intention of network sandboxing is to avoid impurities like trying to download additional stuff during the build.  Working with "localhost" is not a problem theoretically, due to each build living in its own network namespace, but apparently something is currently too different in there.

BTW, nix sandboxing has no idea about phases &ndash; it just invokes the builder which can do anything.  It's a matter of nixpkgs that we typically use bash with the stdenv scripts that do the phases.

gethostbyaddr: I'm afraid it's not clear to me from the documentation whether the function is supposed to try getting some *name* for the address.  That might as simple as missing `/etc/hosts` with `127.0.0.1 localhost \n ::1 localhost`.
