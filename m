From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk: keep source files for IDE support
Date: Tue, 03 May 2016 11:31:41 +0000
Message-ID: <15155.c216501442@nixpkgs.nixlore.dev>
In-Reply-To: <15155@nixpkgs.nixlore.dev>
References: <15155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15155#issuecomment-216501442
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yawnt other than reduced /nix/store size and finer dependencies, none.

@copumpkin @joachifm Maybe we should have nice syntax for joining outputs? For example:

```
let
wrapper = ''
  export JAVA_HOME="${pkgs.oraclejdk.combine [out dev]}"
  ...
'';
```

That would be better than 

```
let
wrapper = ''
  export JAVA_HOME="${pkgs.oraclejdk.override { includeSources = true; }"
  ...
'';
```

because doesn't trigger rebuild.
