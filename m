From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: Switch to lib.makeScope for `overrideScope` support
Date: Sun, 25 Aug 2019 18:53:11 +0000
Message-ID: <67422.c524654724@nixpkgs.nixlore.dev>
In-Reply-To: <67422@nixpkgs.nixlore.dev>
References: <67422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67422#issuecomment-524654724
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about the case where I need two packages, one needs jsonschema==2.* and the other needs jsonschema>=3. Won't the buildEnv still create a PYTHONPATH that has both versions on it?

Example of a shell.nix:
```
...
buildInputs = [
  jupyter_server # needs jsonschema_3
  jsonschema_2
];
...
```
