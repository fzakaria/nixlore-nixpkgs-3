From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyftdi: init at 0.29.4
Date: Sat, 11 May 2019 01:29:21 +0000
Message-ID: <61256.r236356661@nixpkgs.nixlore.dev>
In-Reply-To: <61256@nixpkgs.nixlore.dev>
References: <61256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61256#pullrequestreview-236356661
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it requires [Python>=35](https://github.com/eblot/pyftdi/blob/v0.29.2/setup.py#L100). Can you add the following?
```nix
  disabled = pythonOlder "3.5";
```
besides that, LGTM
