From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setuptools-scm was unable to detect version
Date: Sun, 12 Sep 2021 20:34:23 +0000
Message-ID: <41136.c917705688@nixpkgs.nixlore.dev>
In-Reply-To: <41136@nixpkgs.nixlore.dev>
References: <41136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41136#issuecomment-917705688
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future readers: Something like `sed -i -e 's/use_scm_version=scm_version..,//g' setup.py` in `prePatch` is likely the easiest way to solve this without depending on the repository being present in the sandbox.
