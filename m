From: "alexanderkranga" <alexanderkranga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incompatible chrome and chromedriver
Date: Thu, 26 Nov 2020 12:57:01 +0000
Message-ID: <85629.c734283699@nixpkgs.nixlore.dev>
In-Reply-To: <85629@nixpkgs.nixlore.dev>
References: <85629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85629#issuecomment-734283699
X-GitHub-Login: alexanderkranga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Recently I had this same issue. Google Chrome was updated to version 87 in all channels, but chromedriver was still at version 85. When running my tests from nix-shell environment 
```nix-shell -p google-chrome chromedriver -I nixpkgs=channel:nixos-unstable```
I got an error message that chromedriver is only compatible with Google Chrome version 85. I think to fix this issue `google-chrome` package needs to be updated along with `chromedriver`. And to ensure this, we could add a test like https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/chromium.nix but for `google-chrome` package. This test would ensure that latest chromedriver can run with latest Google Chrome browser.
@primeos @msteen I see that you guys are maintainers for `google-chrome` package. Can you please let me know what needs to be done to address this issue?

Thank you in advance!
