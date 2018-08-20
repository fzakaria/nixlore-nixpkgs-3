From: "ariutta" <ariutta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Never put `buildInputs` and `propagatedBuildInputs` on the PATH
Date: Mon, 20 Aug 2018 19:05:08 +0000
Message-ID: <28325.c414427684@nixpkgs.nixlore.dev>
In-Reply-To: <28325@nixpkgs.nixlore.dev>
References: <28325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28325#issuecomment-414427684
X-GitHub-Login: ariutta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314, not sure if that response was for me, but for my use case, I don't want cyclic dependencies. I need a run-time environment that matches the build-time environment of `buildInputs`. Right now, I get around that by using `buildInputs` and then calling the full path to the binary of the dependency I need at run-time, e.g., if I need `date` at run time, I call `${coreutils}/bin/date`.
