From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.opentelemetry-*: 1.43.0/0.64b0 -> 1.46.2/0.66b2
Date: Tue, 29 Dec 2026 22:11:24 +0000
Message-ID: <585167.c8201533933@nixpkgs.nixlore.dev>
In-Reply-To: <585167@nixpkgs.nixlore.dev>
References: <585167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585167#issuecomment-8201533933
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3 `passthru` tests need checking against `staging`:

- [x] `.#python3Packages.opentelemetry-sdk.passthru.tests.opentelemetry-sdk`
- [ ] `.#python3Packages.opentelemetry-exporter-http-transport.passthru.tests.opentelemetry-exporter-http-transport`
- [ ] `.#python3Packages.opentelemetry-exporter-otlp-proto-http.passthru.tests.opentelemetry-exporter-otlp-proto-http`

The last two are about 380 rebuilds, still running.

Then there is `.#python3Packages.opentelemetry-exporter-prometheus` which causes a full LLVM + rustc rebuild.

I checked most of these against `master` but some failed there due to `logfire` failing to build. This will likely need a `logfire` update, a `pythonRelaxDeps` is not enough, the OTEL SDK has changed enough, and `logfire` (at least the pinned version) is importing SDK internals:
```
       >   File "/nix/store/pclg4v21wld6r4bbml0pm7z0f70wwp14-python3.14-logfire-4.41.0/lib/python3.14/site-packages/logfire/_internal/config.py", line 37,
 in <module>
       >     from opentelemetry.sdk._logs._internal import SynchronousMultiLogRecordProcessor
       > ModuleNotFoundError: No module named 'opentelemetry.sdk._logs._internal'
```
