From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aws-sdk-cpp is out of date in master
Date: Fri, 22 Feb 2019 19:58:07 +0000
Message-ID: <54546.c466526991@nixpkgs.nixlore.dev>
In-Reply-To: <54546@nixpkgs.nixlore.dev>
References: <54546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54546#issuecomment-466526991
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If this could be added to the packages that are automatically updated by the semi-automated system of someone named Ryan that would be better.

It updates all packages in repology.org as long as the update can be built. It could not update aws-sdk-cpp from 1.6 to 1.7 because this required manual changes, but it should be able to update it going forward: https://repology.org/project/aws-sdk-cpp/versions

> Can this also be cherry picked to 18.09, because the version in 18.09 fails to build from source?

It seems that aws-sdk-cpp in release-18.09 does build: https://hydra.nixos.org/job/nixos/release-18.09/nixpkgs.aws-sdk-cpp.x86_64-linux, and I have confirmed this by rebuilding it. `aws-sdk-cpp` is a dependency of `nix` so I'm reluctant to update it without a good reason.
