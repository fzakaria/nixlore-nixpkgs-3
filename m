From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wrapPythonProgram: use site.addsitedir instead of PYTHONPATH
Date: Mon, 15 Aug 2016 12:06:05 +0000
Message-ID: <17749.c239786923@nixpkgs.nixlore.dev>
In-Reply-To: <17749@nixpkgs.nixlore.dev>
References: <17749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17749#issuecomment-239786923
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i consider usage of `-prefix` a bug. some programs will break or behave differently just because somewhere in environment there is a `PYTHONPATH` defined. i'm strongly about merging this asap.

we should never allow to extend `PYTHONPATH` this way but provide a way (eg. via buildEnv) to create custom python environments.
