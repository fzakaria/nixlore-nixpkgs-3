From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildbot9 and plugins
Date: Sun, 14 Aug 2016 09:05:01 +0000
Message-ID: <17699.c239663452@nixpkgs.nixlore.dev>
In-Reply-To: <17699@nixpkgs.nixlore.dev>
References: <17699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17699#issuecomment-239663452
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR.

I saw you use `buildPythonApplication`, then call the `buildbot` functions from `python-packages.nix`.
This we only do with libraries (`buildPythonPackage`) in which case you want to have the packages available for the different (versions of) interpreters. 

In this case you likely only use it as an application, and it would be sufficient having it available for only one interpreter. In that case you indeed use `buildPythonApplication`, but you don't call it via `python-packages.nix`. Now I don't use `buildbot` myself so I don't know whether different versions are needed or not. If they are needed though, you should use `buildPythonPackage` and not set `namePrefix`.
