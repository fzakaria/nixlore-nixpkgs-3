From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` married to NixOS
Date: Mon, 09 Sep 2019 11:40:34 +0000
Message-ID: <57123.c529431605@nixpkgs.nixlore.dev>
In-Reply-To: <57123@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123#issuecomment-529431605
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A 5 seconds reply, before a larger one coming over the weekend.

> ### _file -> file
> 
> I've used `_file` for my custom modules already. There has to be backwards compat. But I also wonder why was it named like that. Maybe, to discourage usage?

I named it `_file`, because we have to carry the source information. The problem of naming it `file` is that `file` is very likely to be a valid attribute set or option name.

What you do not see is that this attribute is propagated at all the level of the evaluation, and will cause issues as soon as a single option is named file. Either you will accidentally define the option, or you will take the value defined as argument as a file location.

`_file` is meant, as the underscore suggests, to be an artifact of the module system, not a valid option name.
