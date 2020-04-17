From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] php.buildEnv: Make the exported php package overridable, improve handling of currently enabled extensions, etc
Date: Fri, 17 Apr 2020 14:41:45 +0000
Message-ID: <85026.c615283532@nixpkgs.nixlore.dev>
In-Reply-To: <85026@nixpkgs.nixlore.dev>
References: <85026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85026#issuecomment-615283532
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Having `enabled` argument does nothing to prevent the issues like the [above with unit](https://github.com/NixOS/nixpkgs/pull/85026#issuecomment-615093007)

It does, though, which is what I meant by

>Also, for this to work properly you probably need the changes in this PR, which allow extensions to be built for the underlying PHP version...

in my reply to @Izorkin and

>This means that you always get the right extensions for your version of PHP. It even works if you apply an override which changes the version or build options of PHP in between.

in my reply to @aanderse.

The way this works is that it saves the current argument function in a list together with all previous ones in `buildEnv`'s closure. When `buildEnv` is then run, this list of functions is folded over, resulting in a fresh list of extensions for the current PHP version.

I can agree that, for the simple case of creating a list of extensions from scratch, it doesn't look as aesthetically pleasing as the previous solution, but other than that I think it's much better. Version mismatch issues are already popping up and not solving them became untenable when overriding was implemented.
