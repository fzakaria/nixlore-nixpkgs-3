From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Click doesn't like locale of Python 3, preventing pipenv from working
Date: Tue, 08 May 2018 22:35:03 +0000
Message-ID: <40146.c387563824@nixpkgs.nixlore.dev>
In-Reply-To: <40146@nixpkgs.nixlore.dev>
References: <40146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40146#issuecomment-387563824
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a workaround, add e.g `export LANG=en_US.utf8` to near the beginning of the `shellHook`, and instead of using nixos's pipenv, just do `pip install pipenv` at the appropriate place in the `shellHook`
