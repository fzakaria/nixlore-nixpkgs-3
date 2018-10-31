From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nativeBuildInputs gives non native dependencies when used with overrides in all-packages.nix
Date: Wed, 31 Oct 2018 18:55:21 +0000
Message-ID: <49526.c434806509@nixpkgs.nixlore.dev>
In-Reply-To: <49526@nixpkgs.nixlore.dev>
References: <49526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49526#issuecomment-434806509
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think this is a known problem (although no one has created an issue for it yet, so this will do). It's pretty difficult because all of the splicing happens in Nixpkgs and we have no reference to the "buildPackages" python2 when you do ```python = python2```. I think this is often solved by doing ```python = buildPackages.python2``` instead.

In terms of solutions, there's not really a good solution to me. We could make callPackage support strings so you could do something like:

```
  python = "python2";
```

Then have callPackage replace the string with ```buildPackages."python2"``` for you as needed. We definitely don't want it using ```buildPackages.python``` though.

This is more of a bandaid than anything. There is definitely a need for better solutions.
