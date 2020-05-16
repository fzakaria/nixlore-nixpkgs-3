From: "jonaprieto" <jonaprieto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add agda-pkg
Date: Sat, 16 May 2020 22:30:24 +0000
Message-ID: <87897.c629714058@nixpkgs.nixlore.dev>
In-Reply-To: <87897@nixpkgs.nixlore.dev>
References: <87897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87897#issuecomment-629714058
X-GitHub-Login: jonaprieto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm not NixOS user, so I might not fully understand this discussion. 

> I don't believe that agda-pkg has any sort of version control. In particular most the commits it retrieves won't work on Agda 2.6.1

@alexarice Do you mean that the libraries in the package-index (their commits) do not compile at the moment with Agda v2.6.1? 

I don't know, that's probably true. Agda changes quite often. In the package-index, we have a few developments in Agda with no specific agda version supported. However that might change in the future, when we have something similar to cabal files. The first attempt could be use
a more detailed library file ".agda-pkg". See https://agda.github.io/agda-pkg/#/?id=agda-pkg-library-file

What version control do you mean? 
Apkg can install the version you need of a library. You can use as the source, many things, for example: the package-index, or the url of a git repository. See more options here https://agda.github.io/agda-pkg/#/?id=installation-of-packages.  If the package-index gets some update, apkg will let you know you need to update the database. It can also update all the libraries after. In the database, there is versioning to control what you are installing, etc.

> which doesn't have anything like a mutually compatible package set, or dependency resolution.

@turion apkg doesn't have "mutually compatible package set" but it has a basic dependency resolution. It will install any library from the field "depend" in the ".agda-lib" file. However, it will only install libraries already indexed in the package-index. However, there is no logic to solve
"version" conflicts between the dependencies. I didn't solve that, based on my experience with Agda. There is no such a need at the moment. It's not Haskell. For Agda, there are just a few packages.

> I am not sure if it is worth doing something like this at the moment when there will likely only be 3-4 working packages

Yes, as I said, there are just a few of packages, so I may agree on this.
