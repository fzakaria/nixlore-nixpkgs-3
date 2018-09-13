From: "sterfield" <sterfield@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Sickbeard/Sickgear/Sickrage: Init and module
Date: Thu, 13 Sep 2018 17:43:01 +0000
Message-ID: <46607.c421091967@nixpkgs.nixlore.dev>
In-Reply-To: <46607@nixpkgs.nixlore.dev>
References: <46607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46607#issuecomment-421091967
X-GitHub-Login: sterfield
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey all, 

@rembo10 No worries, I agree with you, it's better to have all similar packages behind the same service. I suppose that, as they are all forks of sickbeard, they work the same.

However, I don't understand why we don't leverage Systemd's [`dynamicUser`](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#DynamicUser=) and all relative options (`RuntimeDirectory`, `StateDirectory`, etc…).

I did that in my PR (see https://github.com/NixOS/nixpkgs/pull/46340/files#diff-f653b9eaf598496872612beefd0cb752R32).

The beginning of `ids.nix` state that:

> We only add static uids and gids for services where it is not feasible
>to change uids/gids on service start, in example a service with a lot of
> files.

And I don't think this is the case here.

What do you think ?

EDIT : formating
