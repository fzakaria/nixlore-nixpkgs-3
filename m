From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] php.buildEnv: Make the exported php package overridable, improve handling of currently enabled extensions, etc
Date: Sun, 26 Apr 2020 20:54:29 +0000
Message-ID: <85026.c619623421@nixpkgs.nixlore.dev>
In-Reply-To: <85026@nixpkgs.nixlore.dev>
References: <85026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85026#issuecomment-619623421
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> {
>   phpWithImagickWithoutFpm743 = phpWithImagick.override {
>     version = "7.4.3";
>     sha256 = "wVF7pJV4+y3MZMc6Ptx21PxQfEp6xjmYFYTMfTtMbRQ=";
>     fpmSupport = false;
>   };
> }
> ```
> 
> Why do we modify derivation's attributes here? Isn't this supposed to happen in `.overrideAttrs`?

Because we're actually overriding the call to `generic`, which takes `version` and `sha256`, as arguments, among other things. If you run `overrideAttrs` on the result, you override the arguments sent to `symlinkJoin`, which is probably not what we want to do.
