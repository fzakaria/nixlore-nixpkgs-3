From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setuptools-scm was unable to detect version
Date: Mon, 18 Apr 2022 11:55:52 +0000
Message-ID: <41136.c1101342698@nixpkgs.nixlore.dev>
In-Reply-To: <41136@nixpkgs.nixlore.dev>
References: <41136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41136#issuecomment-1101342698
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I ran into this when a module started using setuptools-scm in an upgrade, so in my case besides adding `SETUPTOOLS_SCM_PRETEND_VERSION = version` I also had to add `nativeBuildInputs = [ setuptools-scm ];`.
