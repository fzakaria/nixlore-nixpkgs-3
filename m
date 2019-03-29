From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jupyterhub: Fix running locally
Date: Fri, 29 Mar 2019 18:37:17 +0000
Message-ID: <58542.c478106173@nixpkgs.nixlore.dev>
In-Reply-To: <58542@nixpkgs.nixlore.dev>
References: <58542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58542#issuecomment-478106173
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jluttine These arguments would be overwritten with `jupyterhub.override { includeNotebook = true; }`, but I don't think we need to add such an argument if nobody minds having it included by default. The only disadvantage is a 17% increase in closure size and the advantage is that it just works by default. I think the advantage far outweighs the disadvantage.
