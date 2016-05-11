From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGithub packages should imply github url in metadata
Date: Wed, 11 May 2016 07:01:59 +0000
Message-ID: <15227.c218378439@nixpkgs.nixlore.dev>
In-Reply-To: <15227@nixpkgs.nixlore.dev>
References: <15227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15227#issuecomment-218378439
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for something like github url its easier than for metadata that has to be indirectly pulled

maybe a convention could help, where a script would extract a number of versions from a repositroy and attach their metadata

as for kinds of repositories, there is pypi, rpm repos, debian repos

it might be helpful to get some basic tooling to interact with the blobs that are around

(btw, i also see a need to track exported apis/abis/rpm/debian names somewhere)
perhaps we should start over in a new issue about metadata automation

(for example it would be really easy to automate building derivations for vendor shipped deb/rpms's if there was a mapping of debian/redhat/fedora package names to nixpkgs and a script that would take debian/rpm metadata and output a nix expression that  obtains the dependencies from pkgs and puts them in as build/runtime inputs)
