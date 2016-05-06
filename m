From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGithub packages should imply github url in metadata
Date: Fri, 06 May 2016 08:06:53 +0000
Message-ID: <15227.c217376028@nixpkgs.nixlore.dev>
In-Reply-To: <15227@nixpkgs.nixlore.dev>
References: <15227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15227#issuecomment-217376028
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not replace `fromFromGitHub` with something along the lines of `mkDerivationFromGitHub`? That function could define appropriate `src` and `meta` attributes directly without adding strange and unused intermediate values to the `src` attribute set.
