From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] GNUstep packages for NixOS
Date: Sat, 31 Jan 2015 11:41:22 +0000
Message-ID: <5197.c72314550@nixpkgs.nixlore.dev>
In-Reply-To: <5197@nixpkgs.nixlore.dev>
References: <5197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5197#issuecomment-72314550
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ashalkhakov if you do that, there's no reason to use nix at all. How would it work e.g. in nix-shell? How would you test two gnustep at once? There should be no reference to the profile.

Who passes that @".GWorkspace-wrapped" ?
It could be possible to create a $out/bin/.wrapped/gworkspace instead of $out/bin/.gworkspace-wrapped. That should solve the problem.

Btw can you explain better what is this NIX_GNUSTEP_\* ? I wonder why you didn't patch directly the GNUSTEP_\* variables.

Another possibility is to create a derivation for the gnustep environment. Let's say:

```
buildGNUStepEnv [ pkg1 pkg2 pkg3 ... ]
```

The function will do a buildEnv, that is symlink all the directories etc. under the same directory, like nix-env does.
Then you `nix-shell theenv.nix` and that would set the necessary environment variables to point to that environment path.
