From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When fish is login shell `env: command not found` is printed on login
Date: Thu, 27 Apr 2017 22:15:35 +0000
Message-ID: <25141.c297854263@nixpkgs.nixlore.dev>
In-Reply-To: <25141@nixpkgs.nixlore.dev>
References: <25141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25141#issuecomment-297854263
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still can't reproduce. 😞 The only difference from the parts you posted to my system was that I didn't set the default shell but the login shell for my user, like this:

```
users.extraUsers.florian = {
    …
    shell = pkgs.fish;
    …
};
```

but even with setting fish as default shell for everybody and not setting it in the user, no env error. I also threw in a reboot to be sure.

Maybe it's something in your fish configs that's not NixOS compatible?
