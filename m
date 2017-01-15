From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Couchpotato: init at 3.0.1 + couchpotato module
Date: Sun, 15 Jan 2017 16:34:55 +0000
Message-ID: <21907.c272706378@nixpkgs.nixlore.dev>
In-Reply-To: <21907@nixpkgs.nixlore.dev>
References: <21907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21907#issuecomment-272706378
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh: Thanks for your input. I tried to address all the issues:
* homepage: Added to metadata
* .py extension: Removed and lowercased to 'couchpotato'
* phases: Did not know about format :)
* not a library: Moved to the normal package tree
* fixup/wrapping: The automatic fixup wraps way more than just the CouchPotato.py resulting in errors as the code tries to load the shell wrapper as python. Additionally the automatic wrapper does not add ```$out/${python.sitePackages}``` to the `$PYTHONPATH` so I kept my original wrapper call but moved it to the fixupPhase.
