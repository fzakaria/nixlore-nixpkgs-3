From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] pythonPackages.google-cloud-*: init all 37 modules
Date: Sat, 03 Nov 2018 13:19:14 +0000
Message-ID: <49657.c435587399@nixpkgs.nixlore.dev>
In-Reply-To: <49657@nixpkgs.nixlore.dev>
References: <49657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49657#issuecomment-435587399
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Definitely something that I would be interested looking into. You are talking about doing something similar to how `haskell` is handled in `nixpkgs`? So as of right now I can think of two issues.

1. Currently there is no pattern followed for naming python packages e.g. is it (`google-cloud-datastore` vs `google_cloud_datastore`)? This may break some peoples setups but it would allow automation of package names and searching for packages easier if we had a rule for naming package attributes and folder names. I could see `name.lowercase().replace('_', '-').replace('.', '-') `. My tool had a hard time getting the package names correct.

2. Running tests. I had to manually add all the tests and the dependencies. There are just too many ways that testing is done in python. I can't think of any solution to this problem. But if we are handling updates this might not be a problem.

I think that `1` is the main blocker. We would just need to establish a convention. With that advice I will not add the meta package `google-cloud`.
