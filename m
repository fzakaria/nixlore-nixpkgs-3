From: "bdimcheff" <bdimcheff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm fails to lock screen due to ignored arguments to X
Date: Tue, 18 Nov 2014 19:35:29 +0000
Message-ID: <5038.c63530733@nixpkgs.nixlore.dev>
In-Reply-To: <5038@nixpkgs.nixlore.dev>
References: <5038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5038#issuecomment-63530733
X-GitHub-Login: bdimcheff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah lightdm basically calls whatever is configured as the X11 path with a different VT number, which is just ignored in this case.  Using the arguments that lightdm provides (or merging them with the ones that come from the wrapper) seems like the solution, but doing all that parsing in the wrapper seems like a bad idea to me.  I'm not really sure what the other options are, though.
