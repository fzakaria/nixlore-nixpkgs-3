From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iosevka: 1.4.3 -> 2.3.0
Date: Sun, 22 Sep 2019 22:07:47 +0000
Message-ID: <68820.c533922857@nixpkgs.nixlore.dev>
In-Reply-To: <68820@nixpkgs.nixlore.dev>
References: <68820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68820#issuecomment-533922857
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think adding devDependencies is the wrong way to go. Because then we would also adding hot-reloaders and stuff unrelated to the build (and runtime) of the application. I Think rather that the dependencies should be extanded, so that we as package maintainers add the packages manually which we need to build. This I did with lumoBuildDeps using hand-made package.json. It's already taking 15 minutes to generate the node-packages, but I don't see a better way to combine small size and fast generation time.
