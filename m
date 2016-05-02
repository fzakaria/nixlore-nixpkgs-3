From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] you-get: init at 0.4.390
Date: Mon, 02 May 2016 05:58:01 +0000
Message-ID: <15150.c216111528@nixpkgs.nixlore.dev>
In-Reply-To: <15150@nixpkgs.nixlore.dev>
References: <15150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15150#issuecomment-216111528
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`propagatedBuildInputs` means that if `X` depends on `Y`, then any dependency on `X` also pulls in `Y`. It's not a good mechanism for optional run-time dependencies.
EDIT: to clarify, putting `X` in `buildInputs` would then bring `Y` into the build environment as well. All the various `buildInputs` primarily affect the environment of the _builder_.
