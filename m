From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add top-level/overrides.nix for package overrides
Date: Fri, 27 Apr 2018 19:35:09 +0000
Message-ID: <39515.c385072504@nixpkgs.nixlore.dev>
In-Reply-To: <39515@nixpkgs.nixlore.dev>
References: <39515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39515#issuecomment-385072504
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, so once it's established that the default attribute (say, imagemagick) should refer to a version with "reasonable" amount of support, and let's say now your personal project needs a minimal imagemagick with only PNG support for your Docker container or whatever...

So I think this is a good example of premature optimization. Unless your project will _break_ with a larger version of imagemagick, it should just refer to ```imagemagick.override { enablePNG = true; }```. The problem is going to come up when there's another package in your Docker container that _needs_ to have a bigger imagemagick. Nix doesn't know that your package could have used the larger version of imagemagick so you'll wind up with BOTH imagemagick-light and imagemagick-full. I suppose we could add some concept of "replaceable" overrides in Nix but I don't think anything like that has been proposed.

If you want your docker container to avoid the "big" version of imagemagick because of space constraints, etc., you should do that in an override. This will only work correctly if you're sure that nothing in your closure needs the larger version of imagemagick (otherwise you'll get double like the above). I'm also in favor of having a flag to "imagemagick" that is something like "light" if the code duplication mentioned is too much. My main objection is putting "light" in the attribute name.

So I definitely think this PR is the right way to go - but I understand that people feel uncomfortable with it. Importantly, though, this won't break overrides _right now_ but just try to contain some of the ugliness in one place.

A key insight to all of this is each top-level attribute in ```all-packages.nix``` should have a unique "src" attribute. This policy IMO would remove lots of the ugliness in ```all-packages.nix```. The on exception I see is in bootstrapping where things like ```fetchurlBoot``` and ```utillinuxMinimal``` are probably unavoidable (though perhaps can be hidden). I'd like to make this an policy official.
