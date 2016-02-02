From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcjs: have Hydra build ghcjs packages
Date: Tue, 02 Feb 2016 00:20:34 +0000
Message-ID: <12739.c178270540@nixpkgs.nixlore.dev>
In-Reply-To: <12739@nixpkgs.nixlore.dev>
References: <12739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12739#issuecomment-178270540
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that package sets below the top-level are only built if they have a `recurseForDerivations = true;` attribute.

However, I suppose an alternative approach would be to create a top-level `haskellJsPackages` (or some other appropriate name), and wrap that in a call to `recurseIntoAttrs`, or something... Not being familiar with the details behind how Hydra traverses the top-level set, I don't know what else that approach would entail.
