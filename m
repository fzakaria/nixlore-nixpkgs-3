From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Backport hedgewars 1.0.0 to 19.09?
Date: Fri, 06 Mar 2020 14:33:05 +0000
Message-ID: <73829.c595794058@nixpkgs.nixlore.dev>
In-Reply-To: <73829@nixpkgs.nixlore.dev>
References: <73829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73829#issuecomment-595794058
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eoli3n Looks like the latest version does not have properly set up version bounds, see https://github.com/hedgewars/hw/commit/ab3c382e67addca38cd6b22df7507729ac098134. You will need to override `hedgewars`’s `network` dependency to `network_2_6_3_1` in `haskell-modules/configuration-common.nix` for now.

Also please open a next issue next time, unless the problem is directly caused by the old one.
