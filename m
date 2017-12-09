From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: Fix splicing in the presence of evaluation errors
Date: Sat, 09 Dec 2017 20:29:07 +0000
Message-ID: <32521.r82334341@nixpkgs.nixlore.dev>
In-Reply-To: <32521@nixpkgs.nixlore.dev>
References: <32521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32521#pullrequestreview-82334341
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/obsidiansystems/nixpkgs/blob/5733afe8be3b572f31ebfd171d5c72b99caa6b45/pkgs/top-level/splice.nix#L57-L60:
```
        # The derivation along with its outputs, which we recur
        # on to splice them together.
        else if lib.isDerivation defaultValue then augmentedValue
          // splicer (getOutputs buildValue) (getOutputs runValue)
```
It seems that protecting against unevaluatable outputs of `buildValue` is correct, but that of `runValue` is wrong: it may hide the errors in the outputs of a crossDrv by replacing them with the outputs of a nativeDrv.
