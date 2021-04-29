From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python test driver does not handle incomplete shell syntax
Date: Thu, 29 Apr 2021 05:19:19 +0000
Message-ID: <73141.c828946036@nixpkgs.nixlore.dev>
In-Reply-To: <73141@nixpkgs.nixlore.dev>
References: <73141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73141#issuecomment-828946036
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that the python testing driver does not [gracefully handle broken pipes](https://stackoverflow.com/questions/180095/how-to-handle-a-broken-pipe-sigpipe-in-python) somewhere around

https://github.com/NixOS/nixpkgs/blob/7ecb53ac5b2fa50eedb2f56310ce1a83ee6aa19e/nixos/lib/test-driver/test-driver.py#L736

The issue being that the `send` method of the resulting socket object does not recover from a broken pipe.

Now, there is another question: why is the pipe broken in the first place?
