From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bazel: 0.24.0 -> 0.26.0
Date: Sun, 02 Jun 2019 07:24:06 +0000
Message-ID: <62336.c498006516@nixpkgs.nixlore.dev>
In-Reply-To: <62336@nixpkgs.nixlore.dev>
References: <62336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62336#issuecomment-498006516
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Legend! Thanks @uri-canva I'll kick off a local test now. I think I'll have to fetch the `java_tools_javac10_darwin-v3.1.zip` as well.

I think I understand what is happening during the `installCheckPhase`. I've got it working if I build on Linux without Nix. Bazel downloads `java_tools_javac10_linux-v3.1.zip` when building the interface jars for junit4 used in the tests.

This is failing under Nix. I'm not 100% clear on how or if this should be fixed. I wonder if the whole approach to these tests may fail, given that Bazel can fetch rules remotely.
