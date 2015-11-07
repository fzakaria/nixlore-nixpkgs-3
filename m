From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix id mismatches
Date: Sat, 07 Nov 2015 17:15:42 +0000
Message-ID: <6722.c154724854@nixpkgs.nixlore.dev>
In-Reply-To: <6722@nixpkgs.nixlore.dev>
References: <6722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6722#issuecomment-154724854
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar: I see that it is a warning but only because this is a lucky case an no other
service were assigned the `uid = 3`.  I would have expected that with `mutableUsers = false`
these information would have been handled in a declarative fashion. Is there any reason why
it shouldn't? Because after subsequent updates, this warning could well end up an error if
not fixed.
