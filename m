From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apacheHttpd package options cannot be properly overridden
Date: Mon, 23 Nov 2015 15:02:18 +0000
Message-ID: <11226.c158961332@nixpkgs.nixlore.dev>
In-Reply-To: <11226@nixpkgs.nixlore.dev>
References: <11226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11226#issuecomment-158961332
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'm coming to the conclusion. The problem is `apacheHttpd.override`, together with the `aprutil`. It's not possible to call `.override` on apacheHttpd because it will fail due to aprutil not supporting ssl.

However I wonder why this happens, since `pkgs.apacheHttpd.override` should be using the older pkgs...

So not a nixos issue.
