From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Research why was `pythonPath` parameter to `buildPythonPackage` introduced
Date: Wed, 12 Nov 2014 18:56:14 +0000
Message-ID: <4949.c62772653@nixpkgs.nixlore.dev>
In-Reply-To: <4949@nixpkgs.nixlore.dev>
References: <4949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4949#issuecomment-62772653
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra so the goal is to have packages added to `$PYTHONPATH` but not in generated scripts or user env? I'd imagine only propagated build inputs should be added to generated scripts as those are the modules that are needed at runtime.
