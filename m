From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: I don't believe super in extends is the unmodified input
Date: Tue, 06 Jun 2017 20:59:34 +0000
Message-ID: <15280.c306615488@nixpkgs.nixlore.dev>
In-Reply-To: <15280@nixpkgs.nixlore.dev>
References: <15280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15280#issuecomment-306615488
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Looks like this likely got lost in the large volume of issues.  The blame history indicates you would likely be the best to comment as it seems you created the original `extends` infrastructure.

The question is whether `super` should be closed over the extending function (and technically any further extending functions) or not?  If it is, as it currently is, you can get recursion issues such as the `emacs` one above.  If it is not, while, I don't actually know what the subtitles might be.

The comment

> has access to the unmodified input (`super`) as well as the final non-recursive representation of the attribute set (`self`)

would leave me to believe the intent may have been for super to have been closed over any extending function up to this point but not at this point or going forward.  That is

```nix
extends = f: rattrs: self: rattrs self // f self (fix rattrs);
```

and not the current

```nix
extends = f: rattrs: self: let super = rattrs self; in super // f self super;
```
