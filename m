From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/physlock: add allowAnyUser option
Date: Sat, 10 Feb 2018 14:33:24 +0000
Message-ID: <34524.c364659118@nixpkgs.nixlore.dev>
In-Reply-To: <34524@nixpkgs.nixlore.dev>
References: <34524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34524#issuecomment-364659118
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Why can't we get the mention bot back? `git blame` has all the info.)

I feel that this change is incorrect.

1) I feel really insecure about introducing new setuid binaries then you can do the same without them.
2) Users could have added dependencies to `physlock.service` (like dropping LUKS keys), this change would ignore all of that.

The proper way to do this is to allow `systemctl start physlock` to all users (no idea how to do this with systemd).

I archive the same effect by simply defining a button:

```nix
services.actkbd.bindings = [
  # "screensaver" and "ms extended 1" keys lock the screen
  { keys = [ 152 184 ]; attributes = [ "any" "exec" ]; events = [ "key" ]; command = "systemctl start physlock"; }
];
```
