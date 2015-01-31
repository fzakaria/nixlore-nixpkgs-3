From: "ashalkhakov" <ashalkhakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] GNUstep packages for NixOS
Date: Sat, 31 Jan 2015 10:04:18 +0000
Message-ID: <5197.c72311901@nixpkgs.nixlore.dev>
In-Reply-To: <5197@nixpkgs.nixlore.dev>
References: <5197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5197#issuecomment-72311901
X-GitHub-Login: ashalkhakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've tracked down the following issue. GWorkspace, when run, fails with "Problem posting notification", with the reason being: NSURL initFileURLWithPath nil string parameter.

This is due to the call [ws fullPathForApplication: wsname] yielding nil (GWorkspace/Dock/Dock.m:132), where wsname = @".GWorkspace-wrapped". Had wsname been @"GWorkspace", things would go as expected. So, I started thinking about alternatives to makeWrapper.

I've introduced NIX_GNUSTEP_\* variables, and the runtime wrapper will only export GNUSTEP_CONFIG_FILE, containing definitions of these variables.

Is it possible to have NixOS maintain NIX_GNUSTEP_\* environment variables automatically? Say a user installs gworkspace, then their NIX_GNUSTEP_SYSTEM_APPS points to ~/.nix-profile/bin. If no GNUstep package is installed, then the NIX_GNUSTEP_SYSTEM_APPS is null (not set). Likewise, if gworkspace is installed system-wide, then NIX_GNUSTEP_SYSTEM_APPS points to a directory under the system-wide profile. Obviously this is only a rough idea.

An alternative would be setting these variables manually (e.g. in extraCmds of myEnvFun). Which approach would you recommend, @lethalman?
