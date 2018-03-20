From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cross stdenv: Make depsBuildBuild overrideable by config too.
Date: Tue, 20 Mar 2018 19:53:53 +0000
Message-ID: <37482.c374734692@nixpkgs.nixlore.dev>
In-Reply-To: <37482@nixpkgs.nixlore.dev>
References: <37482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37482#issuecomment-374734692
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test:
```
nix eval '(import ./. { crossSystem.config = "aarch64-unknown-linux-gnu"; config.packageOverrides = super: { asdfasdf = "asdf"; }; }).buildPackages.buildPackages.buildPackages.asdfasdf'
```
