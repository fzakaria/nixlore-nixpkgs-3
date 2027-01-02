From: "ern775" <ern775@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iloader: 2.4.5 -> 2.4.9
Date: Sat, 02 Jan 2027 07:09:41 +0000
Message-ID: <608841.c8301479985@nixpkgs.nixlore.dev>
In-Reply-To: <608841@nixpkgs.nixlore.dev>
References: <608841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608841#issuecomment-8301479985
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems the hash for the darwin node modules is different somehow:
```sh
  error: hash mismatch in fixed-output derivation '/nix/store/dd0sf8393pm69jiwmvkpqw3ggg2j4q7p-iloader-node_modules-2.4.9.drv':
           specified: sha256-Y1EIr9RL3kMe2TQyPgZVyeod466fQ3Df2rklAb9LaGU=
              got:    sha256-C+AfqY7SfvwNIQ8esmfWtIOao/oldVRWXAFUct0SpJU=
```
I had gotten around this by adding `--cpu="*"` and `--os="*"` but that doesn't seem to work now. Probably better to just add seperate hashes for the different platforms.
