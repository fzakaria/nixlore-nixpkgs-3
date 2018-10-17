From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Security Update: pythonPackages.moinmoin: 1.9.9 -> 1.9.10
Date: Wed, 17 Oct 2018 20:19:45 +0000
Message-ID: <48589.c430773833@nixpkgs.nixlore.dev>
In-Reply-To: <48589@nixpkgs.nixlore.dev>
References: <48589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48589#issuecomment-430773833
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could somebody explain to me please how it's possible that OfBorg runs the tests even if doCheck is not explicitly set to true? 

 `buildPythonPackage` enables  `doCheck` on all platforms by default (at least when using `setuptools`, which it does in most cases). This is different to non-Python packages, where `doCheck = false` by default.
