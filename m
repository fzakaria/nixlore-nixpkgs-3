From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.locustio: use flask 0.10.1 instead of 0.12 which broke tests.
Date: Fri, 28 Jul 2017 11:42:24 +0000
Message-ID: <27712.c318631014@nixpkgs.nixlore.dev>
In-Reply-To: <27712@nixpkgs.nixlore.dev>
References: <27712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27712#issuecomment-318631014
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs is a curated set where we try to maintain only a single version of each package in order to prevent collisions between multiple versions in a closure. `flask_assets` is a relatively minor package (though a dependency of `octoprint`) so that doesn't warrant an extra version. 

If `flask_assets` cannot handle the current version of `flask`, then they need to release a version that can. Until then, that could mean this package in Nixpkgs is broken.
