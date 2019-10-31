From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package libabigail
Date: Thu, 31 Oct 2019 14:40:31 +0000
Message-ID: <72341.c548407763@nixpkgs.nixlore.dev>
In-Reply-To: <72341@nixpkgs.nixlore.dev>
References: <72341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72341#issuecomment-548407763
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for taking a look at this. Bash-completions would be nice. I do not also see a reason not to use C++11, looking at the source code it might add some extra tools for visualization. I have no idea why it fails with the error but since I cannot grep hardened in git://sourceware.org/git/libabigail.git, perhaps it is an artefact of the tarball. Perhaps try adding `autoreconfHook` to `nativeBuildInputs` to re-generate the `configure` script. And while at it, could you move `pkg-config` there as well?
