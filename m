From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud module: changing config doesn't propagate to the module
Date: Tue, 09 Apr 2019 18:18:50 +0000
Message-ID: <49783.c481371903@nixpkgs.nixlore.dev>
In-Reply-To: <49783@nixpkgs.nixlore.dev>
References: <49783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49783#issuecomment-481371903
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since upstream mixes state and config it's questionable whether their configuration format is somehow supposed to be backwards-compatible (as it's only supposed to be used internally by Nextcloud). Hence I'm afraid that this will make i.e. upgrades even harder in case of configuration changes, so :-1: from me.

As the issues are documented in the manual now, folks are warned and I think that this is a better option in contrast to adding more complexity to `nextcloud-setup.service`.

I suggest we either close this for the reasons @flokli already stated or wait for an appropriate upstream fix.
