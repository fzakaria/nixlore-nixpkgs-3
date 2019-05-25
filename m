From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildBazelPackage does not work with sandbox for projects with external dependencies
Date: Sat, 25 May 2019 08:46:18 +0000
Message-ID: <61760.c495888634@nixpkgs.nixlore.dev>
In-Reply-To: <61760@nixpkgs.nixlore.dev>
References: <61760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61760#issuecomment-495888634
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly I don't remember much about Bazel from several years ago but `buildBazelPackage` actually has support for `bazel fetch`. Check out `tensorflow` derivation which has `fetchAttrs.sha256` defined. It works in two steps:

1. First a fixed-output derivation builds outside of sandbox which runs `bazel fetch`;
2. Then an actual derivation builds which runs `bazel build`.
