From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: disable tests
Date: Sat, 18 Aug 2018 18:15:19 +0000
Message-ID: <44864.c414076817@nixpkgs.nixlore.dev>
In-Reply-To: <44864@nixpkgs.nixlore.dev>
References: <44864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44864#issuecomment-414076817
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I understand the issue here; **I may be overlooking something** or misunderstanding.

[prometheus_2 builds (seemingly) fine](https://hydra.nixos.org/build/79492703/nixlog/1)latest build on hydra as of now, but does have an ignored failure in the log:
```
=== RUN   TestRecoverParserRuntime
parser panic: runtime error: index out of range
[...]
vector result 0 metric
--- PASS: TestEvaluations (4.81s)
PASS
```
You say:

> At the moment, package is broken and people running Prometheus 2 can't rebuild systems anymore.

How are they unable to rebuild their systems if the package (`prometheus_2`) itself builds fine even if there is a failing test?

I have verified, also, that the package builds locally by forcing a rebuild, and it does build without failure (with the silently failing test).

IF the issue is that prometheus *fails to run* **because** of the issue causing the silently failing test, the better approach would be to ensure the test *fails the build* and not to disable all tests, right?

* * *

Additionally, when there is a failure *in one test* from upstream, I think the more common approach is to disable *that test only* through a project or framework specific method (e.g. a patch, `sed` the test out or `rm` the files).
