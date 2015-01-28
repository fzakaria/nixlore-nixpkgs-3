From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/apache: Replace port option by listen option
Date: Wed, 28 Jan 2015 16:29:21 +0000
Message-ID: <5964.c71865616@nixpkgs.nixlore.dev>
In-Reply-To: <5964@nixpkgs.nixlore.dev>
References: <5964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5964#issuecomment-71865616
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra : I tried preserving backward compatibility in this patch:
http://mawercer.de/tmp/patch-infinite-recursion.patch
1) rewrite sub options using optionSet so that config can be passed
2) reintroduce port, if != 0 set listenOn config to a value causing the default of listenOn to be ignored. This  works for mainServer, but adding the virtualHosts = listToAttrs code causes an infinite recursion.

I'm not willing to spend time on debugging this because my final goal is replacing this all anyway because there are many "stateful" use cases which cannot be represented by configuration.nix. One example is live migration, another is allowing customers to add emails and so on. 
. Changing listen to listenOn is trivial as well as fixing the spelling. I'd prefer working on what is important to me rather than trying to make this perfect and debugging the infinite recursion.

If this means the patch will not get merged I'm fine with it. It works for my small use case.

Remark: The question arising is: What should happen if both get set: port and listenOn. Should port be disregarded? Then using default only could work.
