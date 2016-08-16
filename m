From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wrapPythonProgram: use site.addsitedir instead of PYTHONPATH
Date: Tue, 16 Aug 2016 15:32:29 +0000
Message-ID: <17749.c240140056@nixpkgs.nixlore.dev>
In-Reply-To: <17749@nixpkgs.nixlore.dev>
References: <17749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17749#issuecomment-240140056
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adnelson and what is that derivation? It cannot be the actual package, it has to be outside of that or it wouldn't be a DAG. Here we're back to my suggestion of https://github.com/NixOS/nixpkgs/pull/16672. It's really easy actually, as you see in the implementation. And we could choose for now to keep `wrapPythonPrograms`.

@bennofs Do you mean adding to PYTHONPATH with Nix, or outside of Nix?
