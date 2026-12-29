From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.opentelemetry-*: 1.43.0/0.64b0 -> 1.46.2/0.66b2
Date: Tue, 29 Dec 2026 22:27:35 +0000
Message-ID: <585167.c8201930098@nixpkgs.nixlore.dev>
In-Reply-To: <585167@nixpkgs.nixlore.dev>
References: <585167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585167#issuecomment-8201930098
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229222735.F3jzyCrJ9H3alOIFrO282YNnKI-Kbmgen-JgxSRXe4g@z>

If I include the changes from https://github.com/NixOS/nixpkgs/pull/585287, it still fails the runtime deps check:
```
> Checking runtime dependencies for logfire_sdk-5.6.0-py3-none-any.whl
>   - opentelemetry-api<1.46.0,>=1.39.0 not satisfied by version 1.46.2
>   - opentelemetry-exporter-otlp-proto-http<1.46.0,>=1.39.0 not satisfied by version 1.46.2
>   - opentelemetry-instrumentation<0.67b0,>=0.41b0 not satisfied by version 0.67b2
>   - opentelemetry-sdk<1.46.0,>=1.39.0 not satisfied by version 1.46.2
>   - opentelemetry-semantic-conventions<0.67b0,>=0.60b0 not satisfied by version 0.67b2
```
Relaxing those five dependencies gets us back to the original issue:
```
>   File "/nix/store/352m98wxx78z1bqy22xbm7jaaq1hi973-python3.14-logfire-sdk-5.6.0/lib/python3.14/site-packages/logfire/_internal/config.py", line
38, in <module>
>     from opentelemetry.sdk._logs._internal import SynchronousMultiLogRecordProcessor
> ModuleNotFoundError: No module named 'opentelemetry.sdk._logs._internal'
```
