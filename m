From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add enableIfSupported helper
Date: Sat, 03 Mar 2018 15:08:20 +0000
Message-ID: <36226.c370154181@nixpkgs.nixlore.dev>
In-Reply-To: <36226@nixpkgs.nixlore.dev>
References: <36226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36226#issuecomment-370154181
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we have a combinatorial explosion of kind of inputs. Build-host-target combinations, propagation, optionality…

I would prefer to have as much of this madness as possible to be supported inside a single input list, with splitting it being optional.

I agree that 
```nix
{
  enableAllSupported = builtins.filter (x: x.available);
}
```
may be a better implementation for multiple-input version, but I do want a single-input marker for optional inputs.
