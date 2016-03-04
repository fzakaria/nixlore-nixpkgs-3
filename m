From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] java program: Init.
Date: Fri, 04 Mar 2016 11:15:01 +0000
Message-ID: <13661.c192237122@nixpkgs.nixlore.dev>
In-Reply-To: <13661@nixpkgs.nixlore.dev>
References: <13661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13661#issuecomment-192237122
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My thought in particular is that it's surprising and distracting for users when JAVA_HOME isn't set, despite installing Java to the system profile. To use this particular solution, they'd have to find it first, and in any case I prefer to have as few ways of getting things wrong as possible.

Maybe we should solve this at a different level. Is there a reason that the setup-hooks aren't all run by default for software installed in the profile, given that they're run when using nix-shell?
