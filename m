From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env -qa shows unfree software
Date: Wed, 18 Dec 2019 19:04:33 +0000
Message-ID: <74622.c567167023@nixpkgs.nixlore.dev>
In-Reply-To: <74622@nixpkgs.nixlore.dev>
References: <74622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74622#issuecomment-567167023
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Failing `nix-env -i` is correct IMO; the problem is that it's silent, as it should fail and show the exception text. In 19.03 this aspect works correctly for me (nix-env 2.3).

19.03 should not have that issue, while 18.09 will. For instance:

```
$ nix-env --arg config '{}' -f channel:nixos-18.09 -iA zoom-us
```
