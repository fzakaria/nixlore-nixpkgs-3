From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OracleJDK8distro defaults to 141 instead of 144 / Packaging of OracleJDK9distro
Date: Sat, 23 Sep 2017 05:54:39 +0000
Message-ID: <29675.c331612990@nixpkgs.nixlore.dev>
In-Reply-To: <29675@nixpkgs.nixlore.dev>
References: <29675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29675#issuecomment-331612990
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh right I forgot I could just see your configuration.nix at https://github.com/Sophia-Gold/configuration.nix/blob/master/configuration.nix, so just put the `oraclejdk8 = let` part (so up to the `});` line) after [line 71](https://github.com/Sophia-Gold/configuration.nix/blob/5e724805fdd76c21b994806adcec68dabf8a99c9/configuration.nix#L71).

Do you see how that works now? Like, your `nixpkgs.config.packageOverrides` should now have a `myHaskellEnv` attribute, and a `oraclejdk8` attribute.
