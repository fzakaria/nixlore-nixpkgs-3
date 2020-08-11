From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirakurun: init at 3.3.0
Date: Tue, 11 Aug 2020 01:38:32 +0000
Message-ID: <48740.c671674249@nixpkgs.nixlore.dev>
In-Reply-To: <48740@nixpkgs.nixlore.dev>
References: <48740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48740#issuecomment-671674249
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to put the braces back on where `lib.optionals` are used. It seems the current implementation doesn't always return a list.
https://github.com/NixOS/nixpkgs/blob/d4bbe9a3ed8343192812577cb41f7f1fbe305c44/lib/lists.nix#L266-L270

Here's the error message from the module:
```
while evaluating the attribute 'value' at /home/midchildan/Documents/src/repos/github.com/NixOS/nixpkgs/lib/modules.nix:281:44:
value is a string while a list was expected, at /home/midchildan/Documents/src/repos/github.com/NixOS/nixpkgs/nixos/modules/services/video/mirakurun.nix:148:16
```
