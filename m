From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: {standard, lib, doc}: What the hell is happening with `priority` properties
Date: Tue, 24 Sep 2019 20:27:52 +0000
Message-ID: <69377.c534734029@nixpkgs.nixlore.dev>
In-Reply-To: <69377@nixpkgs.nixlore.dev>
References: <69377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69377#issuecomment-534734029
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... also the scholar does not know if initial default is `0` - are `priorities` are positive integers or not? He does not know - he says everyone should try them-selfves, is that is true.

But some lonely knowledgeable person by the candle somewhere knows that they can be negative, because there is only 4 rare packages in `NixPkgs` that:
```shell
pkgs> rg 'priority = -'

pkgs/tools/security/gnupg/1compat.nix
28:    priority = -1;

pkgs/os-specific/linux/rtlwifi_new/default.nix
38:    priority = -1;

pkgs/os-specific/linux/tbs/default.nix
60:    priority = -1;

pkgs/development/interpreters/python/cpython/2.7/default.nix
291:      priority = -100;
```
