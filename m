From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs manual: advise against overriding whole phases
Date: Sat, 03 Jun 2017 20:37:36 +0000
Message-ID: <26345.c306000018@nixpkgs.nixlore.dev>
In-Reply-To: <26345@nixpkgs.nixlore.dev>
References: <26345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26345#issuecomment-306000018
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May I suggest to change the default builder in this respect.
For example, when "make install" does not work, using `installPhase = ...;` is much more natural than `dontInstall = true; postInstall = ...`. Plus, in the later case, you cannot be sure that your postInstall runse before postInstall hooks.

tl;dr; I think hooks should not be part of the phase, and should not be explicitly overriden if need be.
