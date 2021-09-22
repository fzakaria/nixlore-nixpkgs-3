From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nobody/nogroup shouldn't be used
Date: Wed, 22 Sep 2021 00:03:06 +0000
Message-ID: <55370.c924474110@nixpkgs.nixlore.dev>
In-Reply-To: <55370@nixpkgs.nixlore.dev>
References: <55370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55370#issuecomment-924474110
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One does now actually get a warning on master if a user is missing a group. I think this should solve this issue here as modules no longer evaluate otherwise.

There are more way more cases than a system user missing a group:
1. `chown`ing to `nobody`
2. running/dropping privileges as nobody:nogroup
3. creating nobody:nogroup files

This should not be closed, yet.
