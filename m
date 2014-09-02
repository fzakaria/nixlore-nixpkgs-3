From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Android update
Date: Tue, 02 Sep 2014 10:29:57 +0000
Message-ID: <3752.c54133856@nixpkgs.nixlore.dev>
In-Reply-To: <3752@nixpkgs.nixlore.dev>
References: <3752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3752#issuecomment-54133856
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Despite the fact that my testcase succeeds, I still see some minor issues.
- Some executables are still unpatched yet installed by the Nix package manager
- I have some remarks about the androidndk.nix patch regarding style: please use camelcase identifiers, e.g. binPath instead of underscore separated ones: bin_path

Maybe besides the version upgrades I can help you a bit with properly integrating your changes by cherry picking some of your stuff and doing some updates myself.

To summarize, I think you basically want the following changes to be applied:
- Adding the android_2_3_3 attribute
- Adding the Android support repository
- Adding the NDK to the top level expression
- Version updates of the SDK components

and some NDK upgrade. I'm not sure what these changes are specifically about.

Later today I'll look into applying the first 4 changes and let you know how it went.
