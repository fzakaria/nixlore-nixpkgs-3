From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't conflate dependencies in `setup.sh`
Date: Sun, 16 Nov 2014 13:42:05 +0000
Message-ID: <4855.c63219309@nixpkgs.nixlore.dev>
In-Reply-To: <4855@nixpkgs.nixlore.dev>
References: <4855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4855#issuecomment-63219309
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@viric: Ah, I didn't think of that "GNU target" doesn't involve dependencies. So, when talking about build inputs, we have only two platforms to care about, not three. Good.

@iElectric: I think "cross" is an unfortunate name, because unless you're doing actual cross-compilation, "cross" inputs would be build inputs for the build host, not for the target.

@edolstra: I like both your proposals. But seing as derivations have a `.nativeDrv` attribute (at least when cross-compiling), I think I'm leaning towards the `nativeBuildIputs` name. That way we get the most symmetry.

When we rename build inputs, I think it'd be good idea to also rename the `.crossDrv` derivation attribute to `.targetDrv`.
