From: "twstagg" <twstagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindery: init at 1.56.0
Date: Tue, 10 Nov 2026 19:56:06 +0000
Message-ID: <581268.c6777748363@nixpkgs.nixlore.dev>
In-Reply-To: <581268@nixpkgs.nixlore.dev>
References: <581268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581268#issuecomment-6777748363
X-GitHub-Login: twstagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261110195606.QjHIlT0qosVogV_D4KGMg54nWGijALrojFvpilSKh4Q@z>

The aarch64-darwin failure is a test-environment limitation rather than a portability problem with the build. I reproduced it and pushed a fix.

The compile and link for darwin/arm64 were fine. Two test functions panic because the macOS build sandbox refuses to bind an IPv6 loopback listener:

```
panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
```

That takes down `tests/integration` (`TestPipeline_GrabImportHistory`, `tests/integration/pipeline_test.go:170`) and `tools/pingdrift` (`TestLiveBuildSHA`, `tools/pingdrift/main_test.go:55`). Everything else on that runner passed. `tests/predeploy`, `tests/security` and `tests/smoke` all report `ok`, and the migrations apply normally, so it's any test that starts an `httptest.Server` and nothing about the code under test. `x86_64-darwin` reported *No rebuilds* because that platform is deprecated and excluded from evaluation, so `aarch64-darwin` was the only Darwin builder that ran.

The fix skips those two on Darwin only. `checkPhase` is overridden wholesale here to widen the test scope past `cmd/bindery`, so `disabledTests` would have had no effect and the skip list has to go through the `-skip` regex:

```nix
skippedTests = [ "TestIndexerCRUD" ... ]
  ++ lib.optionals stdenv.hostPlatform.isDarwin [
    "TestPipeline_GrabImportHistory"
    "TestLiveBuildSHA"
  ];
```

I have no Darwin builder, so I can only speak for Linux. The `x86_64-linux` skip regex is byte-identical to the previous one, so Linux behaviour is unchanged, and evaluated against `aarch64-darwin` it gains exactly the two names above. `nix-build -A bindery` succeeds, `nixpkgs-vet` reports `Validated successfully` against `master` at `40f548710a81`, and `nixfmt`/`deadnix`/`statix` are clean.

Could the review be re-triggered to confirm the Darwin side? If it still fails for a different reason I'd rather narrow `meta.platforms` to `lib.platforms.linux` than ship a platform claim nothing has built.
