From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/75] Stdenv shell instead of bin sh
Date: Sun, 19 Jul 2015 11:56:03 +0000
Message-ID: <8881.c122651593@nixpkgs.nixlore.dev>
In-Reply-To: <8881@nixpkgs.nixlore.dev>
References: <8881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8881#issuecomment-122651593
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems to me that many of these cases (install, postInstall, …) do not require such hand made modification. the patchShebangs phase should already handle scripts which are using #!/bin/sh and replace them by the version of sh which is available in the path, which is most likely to be the stdenv.shell.

Maybe, to make it explicit, we could just use `#!/patch-shebangs/sh`.
