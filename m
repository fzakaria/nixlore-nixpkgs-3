From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithPackages fails due to 094edba
Date: Sat, 02 Nov 2013 15:00:57 +0000
Message-ID: <1161.c27623611@nixpkgs.nixlore.dev>
In-Reply-To: <1161@nixpkgs.nixlore.dev>
References: <1161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1161#issuecomment-27623611
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`haskellPlatform` exports ghc binaries that collide with the ones provided by the wrapper. If you remove that attribute and replace it with the list of packages that you're actually interested in, then the error will disappear. See the discussion at https://github.com/NixOS/nixpkgs/commit/d64917ad17277b8e16893ee31533ec2e33446fa7#commitcomment-4478148 for further details about this issue.
