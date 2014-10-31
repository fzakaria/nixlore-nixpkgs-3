From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutableUsers regression
Date: Fri, 31 Oct 2014 16:55:25 +0000
Message-ID: <4747.c61291882@nixpkgs.nixlore.dev>
In-Reply-To: <4747@nixpkgs.nixlore.dev>
References: <4747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4747#issuecomment-61291882
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed a fix that makes `password` behave in the old way for now. But we should probably make `password`, `passwordFile` and `hashedPassword` behave consistently for the mutableUsers = false and = true cases, i.e, always overwrite the current password. For the use case of setting an initial password with `mutableUsers = true`, we should add a separate `initialPassword` option (which subsumes the root-specific `initialRootPassword` option). We can emit a warning for users of `password` that they probably want to use `initialPassword`.
