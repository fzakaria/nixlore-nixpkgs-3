From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lean4: bundle external kernels
Date: Fri, 27 Nov 2026 20:07:17 +0000
Message-ID: <591796.c7227194527@nixpkgs.nixlore.dev>
In-Reply-To: <591796@nixpkgs.nixlore.dev>
References: <591796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591796#issuecomment-7227194527
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127200717.ebFJMEtQzYbAGj4SVuygixIHMmMEQbAD7CygAykQ3TQ@z>

> > Mainly I would suggest to use the revisions from upstream: https://github.com/leanprover/lean4/blob/v4.36.0/src/CMakeLists.txt.
> 
> I agree with this in spirit, but there is the annoying issue that upstream builds `lean4lean` and `con-leche` with an older version of the Lean toolchain (by using `elan` during the build).
> 
> I'm not sure what the best solution here is. For now I have pinned `lean4lean` and `con-leche` to the first refs bumping [their](https://github.com/digama0/lean4lean/blob/master/lean-toolchain) [`lean-toolchain`](https://github.com/leanprover/con-leche/blob/master/lean-toolchain) files to 4.36.0 and did approximately the same with [con-ron](https://github.com/leanprover/con-ron/blob/master/proof/lean-toolchain).

Ah, I noticed this as well. I guess it's okay then. (Upstream has a bit of a circular reference, in the sense that they cannot build lean4lean and con-leche with v4.36.0 without first _releasing_ v4.36.0. We can just wait for the release.)

> 
> I'm also not sure how/if we can add update scripts that do what we want them to do. (In particular I removed the update script on `nanoda-lib` for now. Maybe we can politely ask upstream to push tags when they bump the version in Cargo.toml ^^')

Yeah I'm not sure either. I don't think there's any way of automatically determining this right now.
