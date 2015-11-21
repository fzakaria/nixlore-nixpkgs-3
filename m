From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] Use per-derivation sandbox profiles
Date: Sat, 21 Nov 2015 19:22:06 +0000
Message-ID: <11001.c158675736@nixpkgs.nixlore.dev>
In-Reply-To: <11001@nixpkgs.nixlore.dev>
References: <11001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11001#issuecomment-158675736
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so you use stuff like `__propagatedSandboxProfile = stdenv.lib.sandbox.importProfile (generateFrameworkProfile name);`. That's really broken, if the result of generateFrameworkProfile is substituted (or inherited from an old version of NixOS, etc.), it won't work. We can't have impurities like that in nixpkgs.
