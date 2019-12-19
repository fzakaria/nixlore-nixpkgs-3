From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: "Sign in with google" causes browser to open, without any link
Date: Thu, 19 Dec 2019 10:06:23 +0000
Message-ID: <75903.c567423475@nixpkgs.nixlore.dev>
In-Reply-To: <75903@nixpkgs.nixlore.dev>
References: <75903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75903#issuecomment-567423475
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI - from memory (as I also have this issue) I at least convinced zoom to launch the correct URL by symlinking the `share/zoom-us/zopen` binary into the `bin` folder of the derivation. IIRC it uses that binary (alongside other means? can't remember) to launch the browser process but expects it to reside alongside the main binary and unless it's under `bin` it can't be found. That was unfortunately as far I got as upon signing it through the browser window the main zoom window would get stuck on "Connecting.." screen and I didn't have any luck getting past that :-/.
EDIT: may have remembered wrong - zopen needs to sit in the current working directory (!).
