From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.makeWrapper: `die`?
Date: Sun, 01 Oct 2017 16:32:56 +0000
Message-ID: <29987.c333388626@nixpkgs.nixlore.dev>
In-Reply-To: <29987@nixpkgs.nixlore.dev>
References: <29987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29987#issuecomment-333388626
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because this is not how you should use `makeWrapper`. Look for examples in nixpkgs. Try this:
```
nix-build -E 'with import <nixpkgs> {}; pkgs.buildEnv { name = "dummy"; paths = []; buildInputs = [ makeWrapper ];  postBuild = "mkdir somedir; wrapProgram somedir";}'
```
