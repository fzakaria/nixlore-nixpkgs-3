From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: parallel: cleanup
Date: Mon, 10 Sep 2018 18:59:32 +0000
Message-ID: <46476.c420023308@nixpkgs.nixlore.dev>
In-Reply-To: <46476@nixpkgs.nixlore.dev>
References: <46476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46476#issuecomment-420023308
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah that looks right (patchShebangs shouldn't be needed, though, it's automatic).

It would be nice to be sure that perl isn't used as a native build input though. Could you try building with ```strictDeps = true```? That makes perl unavailable in the PATH of the builder.
