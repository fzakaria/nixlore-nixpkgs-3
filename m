From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus: fix dconf dependency
Date: Tue, 24 Nov 2015 09:15:56 +0000
Message-ID: <11108.c159203773@nixpkgs.nixlore.dev>
In-Reply-To: <11108@nixpkgs.nixlore.dev>
References: <11108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11108#issuecomment-159203773
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gebner "not functional" is hard to say. It should work, that's only a warning about settings not being saved.

I'm accepting this PR only because I hope to add a `services.dconf.enable`, so that all such services can add a `services.dconf.enable = mkDefault true;` which is overridable by the user, and it will also add the gio module in the user env instead of putting it in the packages.
