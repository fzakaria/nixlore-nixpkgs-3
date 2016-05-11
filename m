From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGithub packages should imply github url in metadata
Date: Wed, 11 May 2016 06:44:42 +0000
Message-ID: <15227.c218375669@nixpkgs.nixlore.dev>
In-Reply-To: <15227@nixpkgs.nixlore.dev>
References: <15227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15227#issuecomment-218375669
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What metadata do your refer to @RonnyPfannschmidt ? In case of GitHub you can use the url as homepage, but aside from that you won't have any other metadata. The same with PyPI. Meta data that is available can be retrieved via an API, but that's not the job of fetchurl and if we would go as far as using fetchurl or derivates for this, that opens the question of what should be hashed then, a file consisting of the source + meta data from API? 

With many repositories we can use the API to extract metadata, urls and hashes, but these would have to be stored somewhere, either in Nixpkgs or retrieved from another repository. When we have that we can make special functions that take into account all this metadata (like `mkDerivationFromGitHub` or `buildPyPIPackage` in #15007) .
