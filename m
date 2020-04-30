From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Octave 5.2.0 fails to build after latest update of dependencies: relink 'libinterp/liboctinterp.la' with the above command before installing it
Date: Thu, 30 Apr 2020 09:28:57 +0000
Message-ID: <86284.c621721454@nixpkgs.nixlore.dev>
In-Reply-To: <86284@nixpkgs.nixlore.dev>
References: <86284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86284#issuecomment-621721454
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl technically we do not yet know, maybe some dependency is just missing for such an override, then it would not be a bug but an enhancement

@fusion809 Edge condition check: if you build the non-overridden version with `--check`, does this succeed?

Also, what happens if you give `withPackages` an empty set of packages? Some very small pure-Python package?
