From: "pschuprikov" <pschuprikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost headers: not recognized as "system"
Date: Fri, 21 Oct 2016 14:48:23 +0000
Message-ID: <15931.c255397476@nixpkgs.nixlore.dev>
In-Reply-To: <15931@nixpkgs.nixlore.dev>
References: <15931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15931#issuecomment-255397476
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat The problem with the previous (before 83cecbdcbcf1fa2d933a4bd2925e086bb7972008) approach was that it only eliminated dependency between outputs of boost itself, so other boost-dependent packages were still dependent on boost-dev? Am I also correct, that it is basically a problem of any library that can be used in a header-only way?

Honestly, I'm uncomfortable with the current solution (e.g., debugger also gets confused), and I would like to investigate other approaches to avoid extra runtime dependencies.
