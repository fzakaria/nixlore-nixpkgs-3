From: "stepcut" <stepcut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Override doesn't compose
Date: Sun, 11 Nov 2018 18:31:34 +0000
Message-ID: <16394.c437693124@nixpkgs.nixlore.dev>
In-Reply-To: <16394@nixpkgs.nixlore.dev>
References: <16394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16394#issuecomment-437693124
X-GitHub-Login: stepcut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also attempting to stack multiple overlays/overrides. Here is my user story:

I work on a development team and we want an overlay for our project and its dependencies. This works fine using overlays + override. Let's call that overlay `development.nix`.

But when developers have a package checked out locally, they'd like to be able to override some of those packages a second time so that the local version is built instead. So let's call that `local.nix`. 

If I attempt to use both overlays, one completely overrides the other.

I can work around this by having `development.nix` explicitly import `local.nix`. 

But it is still a bit disappointing that I need to create an adhoc solution to this problem and that the 'obvious' thing of just importing additional overlays does not work.
