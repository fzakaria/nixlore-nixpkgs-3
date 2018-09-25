From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protobuf: 3.5.1.1 -> 3.6.1, grpc: 1.10.1 -> 1.15.0
Date: Tue, 25 Sep 2018 03:08:36 +0000
Message-ID: <47184.c424193123@nixpkgs.nixlore.dev>
In-Reply-To: <47184@nixpkgs.nixlore.dev>
References: <47184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47184#issuecomment-424193123
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to add protobuf 3.6.1 first (in #47307), and then switch the default protobuf from 3.4 to 3.6 (as done in this PR) and the default python protobuf from 3.5 to 3.6 (as done in #45709).

> Probably we can come up with some reasonable amount of dependencies to build and test

It seems reasonable to rebuild only those packages that run `protoc` or use `protoc`-generated files from their dependencies, but they are not known in advance.

You don't have to rebuild everything to propose a PR, only to indicate the amount of testing that has been done.

> This library is backward compatible across versions.

Protobuf introduces breaking changes in every minor release: we do have to check every package that depends on it. For example, while testing this update I noticed that `pokerth` fails to build and needs to be restricted to `protobuf3_4`, and `protobufc` fails to build and needs to be updated to 1.3.1. A lot more might have to be done to switch the default to 3.6.
