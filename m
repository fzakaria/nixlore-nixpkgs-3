From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetype: disable patent-encumbered code by default
Date: Thu, 27 Mar 2014 18:13:25 +0000
Message-ID: <2020.c38840677@nixpkgs.nixlore.dev>
In-Reply-To: <2020@nixpkgs.nixlore.dev>
References: <2020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2020#issuecomment-38840677
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel: how simple :-) Thanks! It will probably be best that way, only in nixos I expect we need to install both old and new fontconfig files, at least for some months. Infinality could get a `configuration.nix` switch, so that the config used was either upstream or infinality. Freetype can then contain infinality code by default, activated by env-vars set by that `configuration.nix` variable.

_(People that don't like patented stuff can solve it by setting an option in packageOverrides and rebuild, or if there was enough interest we could later have some easy-to-use dependency exchanger without rebuilding for such cases.)_
