From: "NickSeagull" <NickSeagull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Would an additional platform check GHC version for Windows Subsystem for Linux make sense?
Date: Sat, 26 Aug 2017 11:47:04 +0000
Message-ID: <28471.c325119010@nixpkgs.nixlore.dev>
In-Reply-To: <28471@nixpkgs.nixlore.dev>
References: <28471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28471#issuecomment-325119010
X-GitHub-Login: NickSeagull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Definitely, disabling it for all of Linux is not feasible at all.

The situation that I'm thinking of is:

* User wants to create package **A** which depends on package **B**
* The package **B** depends on GHC8+, but its author didnt enable the `large-address-space` flag.

How the user would proceed on enabling that flag, and furthermore, could they dynamicly enable it in their `default.nix` file? I think it would be interesting if the check was automatic @peti
