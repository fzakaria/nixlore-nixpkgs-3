From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Upstream sessions
Date: Wed, 25 Jul 2018 10:22:39 +0000
Message-ID: <43992.c407708011@nixpkgs.nixlore.dev>
In-Reply-To: <43992@nixpkgs.nixlore.dev>
References: <43992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43992#issuecomment-407708011
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It appears you've done (at least well enough) what you've set out to do and retain legacy support :)

Yeah, mostly moved some code around so things should hopefully work the same as before.

On the GPaste/sessionPath issue; We could keep `gnome3.sessionPath` by adding the code to `displayManager.sessionCommands`. Checking against eg. `$XDG_CURRENT_DESKTOP` would keep the current behavior of only applying the `sessionPath` when launching a gnome session too. 

That should keep any potential breakage down, making it easier to land this PR? Does that make sense @jtojnar ?
