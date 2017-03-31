From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform: 0.9.1 -> 0.9.2
Date: Fri, 31 Mar 2017 12:36:22 +0000
Message-ID: <24505.c290700428@nixpkgs.nixlore.dev>
In-Reply-To: <24505@nixpkgs.nixlore.dev>
References: <24505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24505#issuecomment-290700428
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't merge yet, there is a flakey test in the kubenetes provider that needs fixing too.

```
=== RUN   TestDiffStringMap
=== RUN   TestDiffStringMap/0
=== RUN   TestDiffStringMap/1
=== RUN   TestDiffStringMap/2
=== RUN   TestDiffStringMap/3
=== RUN   TestDiffStringMap/4
=== RUN   TestDiffStringMap/5
--- FAIL: TestDiffStringMap (0.00s)
--
    --- PASS: TestDiffStringMap/0 (0.00s)
    --- PASS: TestDiffStringMap/1 (0.00s)
    --- PASS: TestDiffStringMap/2 (0.00s)
    --- PASS: TestDiffStringMap/3 (0.00s)
    --- PASS: TestDiffStringMap/4 (0.00s)
    --- FAIL: TestDiffStringMap/5 (0.00s)
--
=== RUN   TestIsInternalAnnotationKey/5
=== RUN   TestIsInternalAnnotationKey/6
--- PASS: TestIsInternalAnnotationKey (0.00s)
    --- PASS: TestIsInternalAnnotationKey/0 (0.00s)
    --- PASS: TestIsInternalAnnotationKey/1 (0.00s)
    --- PASS: TestIsInternalAnnotationKey/2 (0.00s)
    --- PASS: TestIsInternalAnnotationKey/3 (0.00s)
    --- PASS: TestIsInternalAnnotationKey/4 (0.00s)
    --- PASS: TestIsInternalAnnotationKey/5 (0.00s)
    --- PASS: TestIsInternalAnnotationKey/6 (0.00s)
FAIL
--
exit status 1
FAIL    github.com/hashicorp/terraform/builtin/providers/kubernetes     0.123s
```
