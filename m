From: "vidbina" <vidbina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: fixed GLib-GIO-ERROR
Date: Mon, 26 Mar 2018 20:38:15 +0000
Message-ID: <37587.c376303667@nixpkgs.nixlore.dev>
In-Reply-To: <37587@nixpkgs.nixlore.dev>
References: <37587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37587#issuecomment-376303667
X-GitHub-Login: vidbina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos and @not-fl3, sorry for necrobumping but I just want to learn why this approach is better than just adding `wrapGAppsHook` to the `nativeBuildInputs`. That is how I "solved" the problem on my own setup and it feels a bit cleaner because
 - there is less repetition since we don't end up redefining the same env vars in every individual package,
 - the wrapper can be improved (or broken :stuck_out_tongue_closed_eyes:) and all packages that utilize it will reflect the change
 - the wrapper does a bunch of things that are probably good practice in terms of GTK app house-keeping but aren't failing yet because a situation hasn't presented itself to remind us that perhaps the setup is still lacking.

I could imagine that the approach in the PR is better in that it only provides the minimal change necessary to resolve the reported error whereas the wrapper may end up doing a lot more that isn't directly related to this problem.

Would like your 2cts on this. Just trying to learn what to do the next time I run into a similar issue :wink:
