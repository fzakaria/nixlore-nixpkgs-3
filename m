From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [discussion] patchShebangs and cross: what tools to use?
Date: Thu, 25 Jan 2018 23:30:07 +0000
Message-ID: <33956.c360635634@nixpkgs.nixlore.dev>
In-Reply-To: <33956@nixpkgs.nixlore.dev>
References: <33956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33956#issuecomment-360635634
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill 

> Or is it to produce outputs meant for hostPlatform?

It is that and that alone.

A long term goal is to kind of allow different outputs to effectively live in different bootstrapping stages. One part of this is giving them different `allowedRequisites`, as we really should indeed enforce that `buildPakages` stuff doesn't make it to `out`, `bin`, `lib`, etc. Another part is making `dev` have a `depsTargetTargetPropagated` dependency on the runtime ones so that if `dev` itself is a `nativeBuildInput`, the offesets cancel out and `out` is a transitive `buildInput` (`pkgsHostTarget` array member in practice).
