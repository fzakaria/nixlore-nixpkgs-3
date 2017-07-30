From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ModuleNotFoundError when attempting to override attributes of buildPythonApplication
Date: Sun, 30 Jul 2017 14:45:49 +0000
Message-ID: <27769.c318906426@nixpkgs.nixlore.dev>
In-Reply-To: <27769@nixpkgs.nixlore.dev>
References: <27769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27769#issuecomment-318906426
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `qutebrowser` expression passes `postFixup` but unfortunately `postFixup` is used also by `buildPythonApplication` or, to be more precise, the underlying `mkPythonDerivation`. That means you cannot just replace the `postFixup` phase.

What you can do, is append your `postFixup` to the current, `postFixup = oldAttrs.postFixup + ''...'';`. Note that means it will create another wrapper around it (there are already two).
