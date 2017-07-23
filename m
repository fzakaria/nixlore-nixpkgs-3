From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Child Bash shells misbehave
Date: Sun, 23 Jul 2017 19:13:07 +0000
Message-ID: <27126.c317275216@nixpkgs.nixlore.dev>
In-Reply-To: <27126@nixpkgs.nixlore.dev>
References: <27126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27126#issuecomment-317275216
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DavidEGrayson I basically agree with everything you wrote. But rewritting the `propagated*BuildInputs` logic will take a good, but so I'd like to come up with an intermediate step we can do immediately.

> unless --pure is not specified

I think you mean unless it *is*?

> The bash that nixpkgs puts on the PATH by default should be have readline support.

I'd like the same "use bash from PATH logic" to apply whether we're doing a `nix-shell` or `nix-build`, but that means we'd need to conditionally control what the derivation's `PATH` attribute looks like. Is that OK?
