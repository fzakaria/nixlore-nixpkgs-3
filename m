From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package updates for maestral
Date: Thu, 14 May 2020 18:36:20 +0000
Message-ID: <87796.c628815765@nixpkgs.nixlore.dev>
In-Reply-To: <87796@nixpkgs.nixlore.dev>
References: <87796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87796#issuecomment-628815765
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is disgusting but it seems to work? Is there a nicer way to express this?

```
  makeWrapperArgs = [
    "--prefix" "PYTHONPATH" ":" "${stdenv.lib.concatStringsSep ":" (map (p: p + "/lib/${python.libPrefix}/site-packages") (python.pkgs.requiredPythonModules pbi))}"
  ];
```
where `pbi` is a let binding that's also used for `propagatedBuildInputs`.

EDIT: If I use the same trick in maestral-qt it works, but only if I explicitly copy the propagatedBuildInputs of maestral into the maestral-qt file. It's good enough for me to use, but for sure it needs a lot of love still.
EDIT2: Current state of things https://github.com/SFrijters/nixpkgs/commits/maestral-update
