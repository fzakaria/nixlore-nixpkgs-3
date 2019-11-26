From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tensorflow-bin build fails
Date: Tue, 26 Nov 2019 23:19:47 +0000
Message-ID: <73703.c558859112@nixpkgs.nixlore.dev>
In-Reply-To: <73703@nixpkgs.nixlore.dev>
References: <73703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73703#issuecomment-558859112
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I could not find whl for 0.15.0. This page lists some: https://www.tensorflow.org/install/pip
> But 0.15 is not there for some reason.

I found some 0.15.0 whl's on PyPi:
https://pypi.org/project/tensorflow-cpu/#files
However they seem to require "tensorflow-cpu-estimator" instead of "tensorflow-estimator", so we would need to add that package (will it conflict with `tensorflow-estimator`?). Also, this way of downloading would break the patterns used in the current `tensorflow-bin`, we would have to switch it to use `fetchPyPi`, probably. I don't think I will take on this.

> Do we even still need it? The source package works pretty well.

Yes, another reason is because `tensorflow-bin` is the `tensorflow` on darwin.
