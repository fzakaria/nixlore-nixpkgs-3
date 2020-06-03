From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pillow: 6.2.1 -> 7.1.2
Date: Wed, 03 Jun 2020 05:57:40 +0000
Message-ID: <77714.c637972341@nixpkgs.nixlore.dev>
In-Reply-To: <77714@nixpkgs.nixlore.dev>
References: <77714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77714#issuecomment-637972341
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeahhh that’s what I was seeing, too. 
Some of these fail to build in a full `nixpkgs-review`, but succeed if built individually. 

For example, I was able to build `batchgenerators` locally for both python3.7 and python3.8.

___

When I went through the `nixpkgs-review` errors before, most of them seemed to be unrelated to pillow, and the only package remaining that I’m unsure of is pytorch, due to its dependency on pillow. 

This is assuming that `batchgenerators` is fixed with my last patch, which seems to be the case/I am able to build it locally. 

I’d be happy to go through the errors for the other packages, but am currently unable to do a full `nixpkgs-review` on any of my desktops. 

___

@jonringer any chance you could get me the logs folder for that review?

Assuming none of the failing build logs are blank... I was seeing a lot of that in my end
