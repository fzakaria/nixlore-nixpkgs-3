From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add the tool "nixos-typecheck" that can check an option declaration to:
Date: Tue, 15 Mar 2016 19:36:48 +0000
Message-ID: <13607.c196988478@nixpkgs.nixlore.dev>
In-Reply-To: <13607@nixpkgs.nixlore.dev>
References: <13607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13607#issuecomment-196988478
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp
Thank you very much for your help!

Could you maybe explain a little bit more on what you mean by exposing everything I need similarly like:
```
(import <nixos> {}).options.boot.consoleLogLevel.type
```
I'm afraid I don't see it myself.

Concerning the overhead for every user, I actually hoped that the implementation would keep that quite low.
The checking for proper use of 'defaultText' and 'literalExample' is done the same way as extracting option details for the documentation. Doesn't that mean that it's only evaluated when `typechecker` in `nixos/default.nix` is evaluated?
For the inference function that checks whether a nixos module option has a type attribute, that function should only be evaluated if `_module.typeInference` is changed from its default value. At least that is what I hoped the module system would do :)
I haven't done any measurements of the change in evaluation time, but I thought it shouldn't be significant. Do you think I'm wrong with that?
