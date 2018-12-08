From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: allow overriding lib
Date: Sat, 08 Dec 2018 20:55:20 +0000
Message-ID: <51109.c445489213@nixpkgs.nixlore.dev>
In-Reply-To: <51109@nixpkgs.nixlore.dev>
References: <51109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51109#issuecomment-445489213
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One downside I'm seeing with overriding `nixpkgs/lib` is that it's not possible to extend `<nixpkgs/lib>` easily anymore. The earlier approach, i.e. using `<nixos-lib>`, allowed to extend `<nixpkgs/lib>` like this:
```nix
import <nixpkgs/lib> // {
  mystuff = "...";
}
```
Now this causes an infinite recursion, and the only solution I'm seeing is to reimplement `<nixpkgs/lib/default.nix>` it the custom lib.

_EDIT_
Without https://github.com/NixOS/nixpkgs/pull/51109/commits/d1451739cad00c89641992ab4514892dfa091a14, the above can be accomplished with following code, which would be good enough for me:
```nix
import <nixpkgs/nixos/../lib> // {
  mystuff = "...";
}
```
I'm going to drop https://github.com/NixOS/nixpkgs/pull/51109/commits/d1451739cad00c89641992ab4514892dfa091a14 from this PR unless there's a reason to keep the redirection in `<nixpkgs/lib/default.nix>`.
