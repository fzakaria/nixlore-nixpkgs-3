From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.sepaxml: 2.0.0 -> 2.1.0
Date: Fri, 02 Aug 2019 20:50:27 +0000
Message-ID: <65750.c517840258@nixpkgs.nixlore.dev>
In-Reply-To: <65750@nixpkgs.nixlore.dev>
References: <65750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65750#issuecomment-517840258
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.13 `xmlschema`'s automatic check to disable "remote tests" fails to detect the lack of network access and `test_remote_schemas_loading` fails.

You can either add this test to the `-k 'not ...'` clause or add to `checkPhase`:

```
substituteInPlace xmlschema/tests/__init__.py --replace "SKIP_REMOTE_TESTS = " "SKIP_REMOTE_TESTS = True #"
```

Not sure which is more likely to prove robust.

(Other than that, WFM on non-nixos linux x86_64 and macos 10.13)
