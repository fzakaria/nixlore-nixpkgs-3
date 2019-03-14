From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing requiredSystemFeatures changes hash
Date: Thu, 14 Mar 2019 20:21:27 +0000
Message-ID: <57649.c473045239@nixpkgs.nixlore.dev>
In-Reply-To: <57649@nixpkgs.nixlore.dev>
References: <57649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57649#issuecomment-473045239
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>As far as I can tell, `requiredSystemFeatures` should not have any influence on the artifact itself, only on the way it is built.  If that is the case, would it be feasible to have it not influence the resulting hash?

If you pass it to `mkDerivation`, it is a variable available to the build script via environment.

Maybe this indeed should be changed (but this would also be a Hydra change, I guess)
