From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/tomcat: allow verbatim config override
Date: Thu, 02 Aug 2018 09:04:53 +0000
Message-ID: <35443.c409858653@nixpkgs.nixlore.dev>
In-Reply-To: <35443@nixpkgs.nixlore.dev>
References: <35443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35443#issuecomment-409858653
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pvgoran you may switch to `nixos-unstable`. Other than that, you can replace `tomcat.nix` NixOS module with one from `nixos-unstable` (see https://nixos.org/nixos/manual/#sec-replace-modules for more details).

> But when and how will the back porting eventually happen? What is the procedure? The change is already rather old.

No backporting. It will be available in stable NixOS 18.09, which will be ready in October (2 months left to release)

> What's the deal with the type of virtualHosts in this PR? Why is its name attribute types.listOf types.str and not just types.str? And its webapps attribute is not described at all!

IMO this is stuff from old author, @svanderburg. Ping him if you want some clarifications. Though `webapps` isn't described, I did use it for deploying tomcat webapps.
