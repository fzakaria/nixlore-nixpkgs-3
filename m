From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Implement standardized "use flags" for Nixpkgs
Date: Fri, 08 Jun 2018 13:26:45 +0000
Message-ID: <39580.c395760219@nixpkgs.nixlore.dev>
In-Reply-To: <39580@nixpkgs.nixlore.dev>
References: <39580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39580#issuecomment-395760219
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm uber-happy about this in general and `slnosLinux` in particular :) Huge thanks for doing something about this in nixpkgs! I have a couple of comments based on SLNOS experience.

Firstly, I feel like you push those options into the global namespace only because you want to avoid both making expression writers to write

```nix
{ config, stdenv, ...
, pulseAudioSupport ? config.withPulseAudio
```

and patching `callPackage`. While I agree that avoiding the former is a good thing, why don't just patch `callPackage` as follows instead?

```diff
-  callPackage = pkgs.newScope {};
+  callPackage = pkgs.newScope config;
```

Secondly, as I mentioned several times before, neither this PR's implementation nor the one above would actually really work because most packages currently override options in arguments to `callPackage`. Those need to be moved to default attrset values in package themselves first (or later, but don't expect this to do any good before that).

Secondly, my main issue with use-flags is that I'd like them to be as close to "feeling like I'm in Gentoo" as possible. The problem with `withCamelCase` and `camelCaseSupport` is that both are ugly because they mangle package names. `calmelCaseSupport` mangles names less but `withSomething` is more often semantically correct (there are cases when `something` doesn't add "support" for anything but the package is linked against `something` for some other reason). However, sometimes even `withSomething` is not entirely correct (assuming "with" means "linked with"/"will refer to this in the closure", not just "built with"), for instance `withPulseAudio` for Firefox would, in fact, be incorrect in such interpretation since Firefox doesn't link against PulseAudio ever, even when built against it (it will `dlopen` it, and PA is added into the closure in the wrapper).

Making a separate namespace for this like `stdenv.use`/`config.use` solves both problems, but makes you write

```nix
{ stdenv, ...
, pulseAudioSupport ? stdenv.use.pulseAudio
```

which is exactly the issue discussed above. That wouldn't be a problem if you could do

```nix
{ stdenv, ...
, useFlags ?
  { pulseaudio ? false
  , ... 
  }
```

instead, but, alas, you can't stack default attrset values in nix.

All of the above combined, I think, inevitably leads to the SLNOS way of applying use-flags separately like this

```nix
{ stdenv, ... }:
{ pulseaudio ? false }:
```

SLNOS uses a separate `callPackage` for this (hence my wish to autogenerate `all-packages.nix` to be able to use a different `callPackage` buy just `map`ing it over), but it just struck me that it could probably be done by just patching `callPackageWith` to apply the scope and then, if the result is still a function, apply the use-flags.

Thoughts?
