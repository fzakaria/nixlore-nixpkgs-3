From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib: introduce binPath
Date: Sun, 25 Aug 2019 20:07:02 +0000
Message-ID: <67392.c524659671@nixpkgs.nixlore.dev>
In-Reply-To: <67392@nixpkgs.nixlore.dev>
References: <67392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67392#issuecomment-524659671
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was actually thinking about this recently in relation to NixOS modules :)

One concern I had is that a user might override a package with a new `pname`, and calls to the package would then fail. I don't see a way to solve this without adding the attribute to `meta` from `mkDerivation`, which would be a bit annoying.

However, I'm not sure to what extent anyone actually cares about being able to override the `pname`.
