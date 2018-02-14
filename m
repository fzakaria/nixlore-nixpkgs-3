From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: 2.93 -> 2.94
Date: Wed, 14 Feb 2018 21:30:23 +0000
Message-ID: <32601.c365751315@nixpkgs.nixlore.dev>
In-Reply-To: <32601@nixpkgs.nixlore.dev>
References: <32601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32601#issuecomment-365751315
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A *good* solution to this issue is one where the last *50* releases of Jenkins can be installed via a binary method and *every* git version could be built from source by simply passing an optional parameter to the package. Since new versions come out each week, the only way to support this is if some daemon would push updates to the Jenkins expression automatically to nixpkgs.

Jenkins upstream cannot be trusted to consistently produce versions that are usable in production.

Once that infrastructure is in place, we can do automated upgrades of Jenkins that don't require any human in the loop anymore. 

The current approach in which a single version is sanctioned as being the best for every user of Jenkins does not match real world operations.

This PR is just a symptom of not having enough options. Instead of removing an option (the last weekly release), please do PRs which *add* options and expand capabilities.
