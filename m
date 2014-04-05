From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] substitute: Preserve newlines at the end of file
Date: Sat, 05 Apr 2014 22:13:28 +0000
Message-ID: <1982.c39652346@nixpkgs.nixlore.dev>
In-Reply-To: <1982@nixpkgs.nixlore.dev>
References: <1982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1982#issuecomment-39652346
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It depends on what everyone feels is best. The current state of substitute seems to be functioning correctly and this patch currently causes the stdenv build to fail as pkgs.substitute is not bootstrapped correctly.

As I understood it @edolstra suggests that leaving the implementation in bash makes bootstrapping easier as we do not need to worry about providing an additional binary.
