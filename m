From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium is not adequately sandboxed on Linux 3.4
Date: Mon, 16 Nov 2015 13:57:59 +0000
Message-ID: <895.c157034989@nixpkgs.nixlore.dev>
In-Reply-To: <895@nixpkgs.nixlore.dev>
References: <895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/895#issuecomment-157034989
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For our own implementation of the user namespaces sandbox (added in c06c636604892bbfcee7d61454104d2974f25fa3), the browser reverted to no sandboxing if no support for user namespaces was available. Since there is an upstream implementation (https://crbug.com/312380), the behavior is to bail out if sandboxing isn't available.

And IMHO this is a good thing, because people who deliberately want to run without sandboxing can still do it with `--disable-setuid-sandbox`, but we could add a way to have an external sandbox binary that can be made setuid.

If someone wants to do that, I'm fine with merging it, but just running silently without sandboxing if initialization fails is not an option.
