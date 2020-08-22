From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmigemo: init at 1.3e
Date: Sat, 22 Aug 2020 16:15:44 +0000
Message-ID: <81132.c678659847@nixpkgs.nixlore.dev>
In-Reply-To: <81132@nixpkgs.nixlore.dev>
References: <81132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81132#issuecomment-678659847
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cohei That's because we don't have `/usr/bin/install` on nixos.  You might able to override the makefile using `makeFlags = [ "INSTALL=install" ]`.  Otherwise you could use the `substituteInPlace` function to replace `/usr/bin/install` by `install` in the right files.
