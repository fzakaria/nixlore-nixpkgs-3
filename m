From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fish vendor initialization scripts not taken into account
Date: Tue, 13 Feb 2018 10:06:18 +0000
Message-ID: <32252.c365214860@nixpkgs.nixlore.dev>
In-Reply-To: <32252@nixpkgs.nixlore.dev>
References: <32252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32252#issuecomment-365214860
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that due to how fish is initialized, the bindings are overwritten.

Looks like bindings must be on the `fish_user_key_bindings` function, I didn't find any documentation about it, just this issue:
https://github.com/fish-shell/fish-shell/issues/1495


 As a workaround, add this to your `config.fish`:
```
function fish_user_key_bindings
  fzf_key_bindings
end
```

But it would be nice to find a better solution
