From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: Workaround to make `which` a run-time dependency
Date: Fri, 05 Apr 2019 03:51:07 +0000
Message-ID: <58989.c480139631@nixpkgs.nixlore.dev>
In-Reply-To: <58989@nixpkgs.nixlore.dev>
References: <58989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58989#issuecomment-480139631
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you wanted you could set `propagatedBuildInputs` to do this more conventionally.
But you already found that the WHICH is not set properly https://github.com/NixOS/nixpkgs/issues/58963#issuecomment-480112202. You could try adding definition like "WHICH=$(type -p which)" into `configureFlagsArray`. Worst case there is an ugly hack to directly `substituteInPlace` the `@WHICH@` in src/library/base/R/unix/system.unix.R, but that should not be needed, I expect.
