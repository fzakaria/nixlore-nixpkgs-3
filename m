From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qtox cannot find libQt5OpenGL
Date: Mon, 30 May 2016 21:28:21 +0000
Message-ID: <15744.c222556588@nixpkgs.nixlore.dev>
In-Reply-To: <15744@nixpkgs.nixlore.dev>
References: <15744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15744#issuecomment-222556588
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's because `qtox` has a custom `installPhase` that does not call its hooks correctly, so the temporary directory never gets deleted (which is required for the `RPATH` to be updated). I'll have it fixed today, but I'm also going to move the deletion to an earlier point in the build process when it cannot be carelessly omitted.
