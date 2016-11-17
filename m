From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.fetchpypi: fetch tarballs from pypi
Date: Thu, 17 Nov 2016 08:21:42 +0000
Message-ID: <20481.c261183712@nixpkgs.nixlore.dev>
In-Reply-To: <20481@nixpkgs.nixlore.dev>
References: <20481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20481#issuecomment-261183712
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 thanks for the review. 

As I wrote in #16005 we cannot use an external repo yet, because nix stable doesn't yet have fetchTarball with hash support. Even so, we could use the method with `buildPyPIPackage` and instead keep the json in this repo, like I do in this PR. I'm going to work on that approach, because that's in the direction we will go eventually anyway. The method I use here is also not so convenient for NixOS stable.
