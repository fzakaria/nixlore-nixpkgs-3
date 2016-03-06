From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ahoviewer: init at 1.4.6
Date: Sun, 06 Mar 2016 13:29:16 +0000
Message-ID: <13667.c192888782@nixpkgs.nixlore.dev>
In-Reply-To: <13667@nixpkgs.nixlore.dev>
References: <13667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13667#issuecomment-192888782
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's the way it should be, yes -- but please move them to `buildInputs` and remove `propagatedBuildInputs` altogether -- it's not applicable here (again, sorry for the confusion from the manual!).

This doesn't install anything because you've replaced default `installPhase`  (which runs `make install`). The proper way to do this is via `postInstall` instead. Also, add `makeWrapper` to `nativeBuildInputs` (and to function arguments) -- without it `wrapProgram` won't be found.
