From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 0.28.2 -> 1.0.1
Date: Mon, 17 Oct 2016 20:06:23 +0000
Message-ID: <19064.c254317865@nixpkgs.nixlore.dev>
In-Reply-To: <19064@nixpkgs.nixlore.dev>
References: <19064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19064#issuecomment-254317865
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you think about getting rid of nixos.patch and replacing all the substituteInPlace by wrapProgram to add all the runtime dependencies to PATH?

I know that @edolstra prefers patching paths over wrapping executables, and I tend to agree. An alternative to wrapping the mesos executables would be providing one wrapper for `tar` (local to this package) so that it resolves `gzip`.

I don't have strong feelings either way, though. How does that sound, vs wrapping mesos?
