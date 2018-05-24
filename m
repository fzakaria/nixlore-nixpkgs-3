From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant fails to load when component doesn't have dependencies
Date: Thu, 24 May 2018 16:00:41 +0000
Message-ID: <41028.c391768507@nixpkgs.nixlore.dev>
In-Reply-To: <41028@nixpkgs.nixlore.dev>
References: <41028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41028#issuecomment-391768507
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know, but there was only `notify.matrix` until recently (and it was listed in `requirements_all.txt`).

Since the `notify.matrix` component now requires the `matrix` component, you should be just fine if you're using `autoExtraComponents`.

However, using something along the lines of
```nix
pkgs.home-assistant.override {
  extraComponents = [ "notify.matrix" ];
}
```
indeed gives you an error because `notify.matrix` was removed from [`requirements_all.txt`](https://github.com/home-assistant/home-assistant/blob/0.69.1/requirements_all.txt).
That has a somewhat positive effect of making the user check why it was removed/what it was replaced by.

In your opinion, what would be the ideal way to deal with this case?
