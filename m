From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geant4 derivations cannot be built in a sandbox
Date: Tue, 08 May 2018 15:53:55 +0000
Message-ID: <39766.c387451287@nixpkgs.nixlore.dev>
In-Reply-To: <39766@nixpkgs.nixlore.dev>
References: <39766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39766#issuecomment-387451287
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is ```dontBuild = true```. You can also put ```dontConfigure = true```, it has no effect yet, but probably will be added sooner or later (#28910).

I also noticed ```geant4.sh``` issue. In principle it should not matter because hooks will be executed after that and they will override G4* variables. But if the cd calls make noise we probably prefer to silence them. I would do ```sed -i 's/export G4\([A-Z]*\)DATA/#export G4\1DATA/' "$out"/bin/geant4.sh```.
