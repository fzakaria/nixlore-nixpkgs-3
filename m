From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R has a large number of superfluous dependencies.
Date: Thu, 24 Nov 2016 21:15:32 +0000
Message-ID: <20695.c262845427@nixpkgs.nixlore.dev>
In-Reply-To: <20695@nixpkgs.nixlore.dev>
References: <20695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20695#issuecomment-262845427
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume in that case `libX11` is linked in when the `tkinter` module is loaded. With R, the interpreter itself links against `libX11` and friends, so if multiple outputs were used then each store path would need its own R interpreter.
