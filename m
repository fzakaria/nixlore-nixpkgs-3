From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python attempts to import incorrect script because of wrappGapps rename
Date: Fri, 16 Jun 2017 07:27:32 +0000
Message-ID: <26225.c308954485@nixpkgs.nixlore.dev>
In-Reply-To: <26225@nixpkgs.nixlore.dev>
References: <26225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26225#issuecomment-308954485
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johnramsden you would have to override the whole `fixupPhase` I think and then use something like `wrapPythonProgramsIn $out "$out $pythonPath$` if I am correct. Its a bit harder with 17.03 compared to current unstable, because unstable has some nice improvements in `buildPythonPackage`.
