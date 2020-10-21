From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Wed, 21 Oct 2020 13:28:28 +0000
Message-ID: <85810.c713573779@nixpkgs.nixlore.dev>
In-Reply-To: <85810@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#issuecomment-713573779
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `manticore` is a symbolic executor and does some heavy processing. It's hard to pick specific tests to disable as there are many taking substantial amount of time:

I would say just disable all of these slow tests, with a goal of getting the whole build time to ~3-5 mins locally. The point of nixpkgs tests isn't to do unit & regression testing on the software, but to check if the package is obviously broken. It's just not worth the compute time to 100% test every package when 95% will catch most problems. In the future, if it breaks but a slow test would have caught it, then maybe that test could be added back in.

```nix
disabledTests = [
  # Slow tests > [INSERT ARBITRARY THRESHOLD] seconds
  "NativeIntegrationTest"
  "testmprotectFailSymbReading"
  "test_ConstraintsForking"
  ...
];
```
