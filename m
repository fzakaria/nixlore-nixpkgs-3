From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: expose pepperFlash version option
Date: Sat, 14 Sep 2019 12:51:43 +0000
Message-ID: <68148.c531477388@nixpkgs.nixlore.dev>
In-Reply-To: <68148@nixpkgs.nixlore.dev>
References: <68148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68148#issuecomment-531477388
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a use-case for running any other version of flash, than adobe's latest? If not, I'd rather not build an escape hatch here, but have flashplayer kept up to date in supported releases.

I think a better approach would be to join npapi - flashplayer (from mozilla) and ppapi - flashplayer (from chromium) into a single top-level derivation:
- This would join forces to keep flashplayer updated
- Overriding the version (like in this PR) could then be done by package overrides
