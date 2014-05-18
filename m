From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] mesos: Add package
Date: Sun, 18 May 2014 12:52:00 +0000
Message-ID: <2391.c43439063@nixpkgs.nixlore.dev>
In-Reply-To: <2391@nixpkgs.nixlore.dev>
References: <2391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2391#issuecomment-43439063
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR.

In Nixpkgs, if a package has optional dependencies, we tend to go for enabling them by default, rather than disabling them. The reasoning for this is that if someone _does_ want those features, they will no longer be able to use Hydra to get binary downloads - they will have to rebuild themselves (as it will imply a dependency change.)

For Mesos, I think people will likely want the dependencies if possible. Would you mind enabling them by default? In this case, perhaps the options should just be removed outright, and we should just always enable them.
