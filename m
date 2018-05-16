From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] geant4 overhaul
Date: Wed, 16 May 2018 22:30:09 +0000
Message-ID: <40618.c389686225@nixpkgs.nixlore.dev>
In-Reply-To: <40618@nixpkgs.nixlore.dev>
References: <40618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40618#issuecomment-389686225
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can only approve these changes. Can't comment on g4py though.

I do wonder, though: is there any reason to default dependencies to `null` when the most probably choice is under the same name? `clhep ? null` is understandable since it's not packaged but the remainder (`expat`, `zlib`, `xercesc`, `motif`, `libGLU_combined`, `xlibsWrapper`, `qt5.qtbase`, `xorg.libXpm.dev` and `xorg.libXmu`) are. If the user does not want to built with the default choice then it can just be overridden, just like now where the `null` must be overridden, yes?
