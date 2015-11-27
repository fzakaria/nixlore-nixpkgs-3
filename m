From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Fri, 27 Nov 2015 15:36:07 +0000
Message-ID: <7701.c160161632@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-160161632
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra lib has to be included because of compatibility with existing `/lib` path linking. But then if you always include the passed derivations in `buildEnv` you end up with `.dev` contents included.

Let's think it's a transition time from `pathsToLink` to `outputsToLink`, and then from `outputsToLink` straight to specifying outputs for every derivation in `systemPackages`?

Also I'd remove `outputsToLink` completely from `buildEnv` at this point. As we can see, it only adds troubles because `pkg.outX.out == pkg.out`.
