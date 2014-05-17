From: "pschuprikov" <pschuprikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oraclejdk7: javaws can't be executed due to loader error
Date: Sat, 17 May 2014 15:47:50 +0000
Message-ID: <2523.c43410366@nixpkgs.nixlore.dev>
In-Reply-To: <2523@nixpkgs.nixlore.dev>
References: <2523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2523#issuecomment-43410366
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that problem isn't about patchelf, but about stripping debug symbols.
I repeated build steps. Right after `strip -S ./bin/javaws` **javaws** starts to produce errors you mentioned. Building with `dontStrip = true` might work as a workaround.
