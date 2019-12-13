From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnet-sdk: Allow multiple packages
Date: Fri, 13 Dec 2019 23:55:00 +0000
Message-ID: <73262.c565653430@nixpkgs.nixlore.dev>
In-Reply-To: <73262@nixpkgs.nixlore.dev>
References: <73262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73262#issuecomment-565653430
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace do you see anything out of the ordinary? it LGTM

the reason why such a construction is necessary is:

dotnet makes the assumption that it's able to download missing sdk's/runtimes to a directory relative to the executable, which ends up being in the nix store, but if the sdk/runtime is already available, then it skips this step. By allowing the sdks/runtimes to be composed through the dotnetPackages.combinePackages function, we can make sure the packages are available, even from mismatching versions (e.g. dotnet_3_1 sdk needs to build a package with dotnet-sdk_2_2).
