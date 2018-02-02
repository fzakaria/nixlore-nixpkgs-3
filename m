From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] security.acme: added reload and restart lists for sytemd targets
Date: Fri, 02 Feb 2018 13:54:11 +0000
Message-ID: <34388.c362592344@nixpkgs.nixlore.dev>
In-Reply-To: <34388@nixpkgs.nixlore.dev>
References: <34388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34388#issuecomment-362592344
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm @fpletz 

# regarding default values
at the moment this is the most important patch so that domain is always assigned to a resonable value (not null but a string) by default. this is an important patch, since i want to read the certificates directly and don't have to check if they are null and then "otherwise" use the attrName.

# regarding restart/reload
creating the new `reload` and `restart` targets was motivated by the idea that one can merge the different configs for a single domain so `nixcloud.email` could use the same TLS certificates as `nixcloud.webservices` but since merging does not work our current solution is to use seperate certs for these two use-cases.

this usage still does not exceed the quota of weekly certs of 4. 

we could basically drop this from the PR and maybe create a new abstraction: `security.TLS` which uses `security.acme` as a backend.
