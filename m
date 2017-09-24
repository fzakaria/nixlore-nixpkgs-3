From: "Sophia-Gold" <Sophia-Gold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OracleJDK8distro defaults to 141 instead of 144 / Packaging of OracleJDK9distro
Date: Sun, 24 Sep 2017 23:01:32 +0000
Message-ID: <29675.c331746339@nixpkgs.nixlore.dev>
In-Reply-To: <29675@nixpkgs.nixlore.dev>
References: <29675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29675#issuecomment-331746339
X-GitHub-Login: Sophia-Gold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I deleted that weird let binding, which _appears_ to work although I won't know until it actually finishes a build, and moved your snippet back to packageOverrides. I'm now getting an error right after the let bindings in that snippet on the line `in pkgs.oraclejdk8.overrideAttrs (oldAttrs: {` that says `value is a function while a set was expected`. Does that make any sense to you or would a trace help?
