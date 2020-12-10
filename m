From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: isDir in pkgs/top-level/impure.nix always succeeds if path exists
Date: Thu, 10 Dec 2020 19:29:25 +0000
Message-ID: <37332.c742744074@nixpkgs.nixlore.dev>
In-Reply-To: <37332@nixpkgs.nixlore.dev>
References: <37332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37332#issuecomment-742744074
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That means the function could be defined as this instead?

```
isDir = path: pathExists (toString path + "/.");
```
