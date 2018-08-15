From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shells: Avoid overriding the environment for other child shells
Date: Wed, 15 Aug 2018 09:36:51 +0000
Message-ID: <44720.c413145967@nixpkgs.nixlore.dev>
In-Reply-To: <44720@nixpkgs.nixlore.dev>
References: <44720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44720#issuecomment-413145967
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, pulled the whole guard into `setEnvironment`. To avoid the wrong indentation in the generated file I used `return` at the top to break out if already done. That also meant changing to `. ${config.system.build.setEnvironment}`.

This is a lot simpler, and should work correctly for fish shell too I believe.
