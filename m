From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody: added optional dependency on zlib
Date: Sun, 22 Mar 2015 21:54:40 +0000
Message-ID: <6894.c84711527@nixpkgs.nixlore.dev>
In-Reply-To: <6894@nixpkgs.nixlore.dev>
References: <6894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6894#issuecomment-84711527
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though the derivation assumes no zlib dependency (`withZlib ? false`), the `prosody` package explicitly enables it, so from the user's point of view, installing prosody will _by default_ use zlib.
I could implement the zlib dependency as an opt-out feature instead if you wish, but that's really just a matter of convention if you ask me.
