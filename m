From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel: 0.24.0 -> 0.25.1
Date: Wed, 08 May 2019 06:03:02 +0000
Message-ID: <61097.c490359308@nixpkgs.nixlore.dev>
In-Reply-To: <61097@nixpkgs.nixlore.dev>
References: <61097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61097#issuecomment-490359308
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch For some reason `native.bazel_version` is not set, and the rule_nodejs rules are failing because of it. This happens at the `installPhase`. I'm stuck on it, thoughts?

```
DEBUG: /build/bazel_zbwenLNJ/out/external/build_bazel_rules_nodejs/internal/common/check_bazel_version.bzl:49:5:
Current Bazel is not a release version, cannot check for compatibility.
DEBUG: /build/bazel_zbwenLNJ/out/external/build_bazel_rules_nodejs/internal/common/check_bazel_version.bzl:51:5: Make sure that you are running at least Bazel 0.17.1.
```
