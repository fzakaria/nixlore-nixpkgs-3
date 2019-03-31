From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jupyterhub: Fix running locally
Date: Sun, 31 Mar 2019 14:06:34 +0000
Message-ID: <58542.c478345000@nixpkgs.nixlore.dev>
In-Reply-To: <58542@nixpkgs.nixlore.dev>
References: <58542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58542#issuecomment-478345000
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda Ah, true! Thanks for clarifying!

I would merge this either as it is now, or add `withNotebook ? true` optional argument so that it is explicit that `notebook` isn't required but is just for convenience added by default. But as said, probably nobody ever cares so much about the slightly larger closure size that they'd set it to `false`..
