From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: append paths from PYTHON<VERSION>PATH env var to sys.path
Date: Wed, 31 Jul 2013 09:35:55 +0000
Message-ID: <792.c21850544@nixpkgs.nixlore.dev>
In-Reply-To: <792@nixpkgs.nixlore.dev>
References: <792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/792#issuecomment-21850544
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have anything against providing hooks to supply additional modules. Not sure what's the best way to do that, but maybe I'd name it `PYTHON3ADDTIONALPATH`, because `PYTHONPATH` is already used by nix internally.

I do have very strong objection of exporting `PYTHON3PATH` in any nix profile by default. If I understand correctly that would pollute global python site-packages with installed software which is very unpure and causes major problems on all other distirbutions.
