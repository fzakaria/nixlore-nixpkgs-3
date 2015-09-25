From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS option defaults referring to store paths should display in manual
Date: Fri, 25 Sep 2015 05:20:07 +0000
Message-ID: <10039.c143129553@nixpkgs.nixlore.dev>
In-Reply-To: <10039@nixpkgs.nixlore.dev>
References: <10039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10039#issuecomment-143129553
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about evaluating the manual with `pkgs = mapAttrs (name: value: "\${pkgs.${name}}") pkgs`? (Maybe with a little extra for handling recurseIntoAttrs)
