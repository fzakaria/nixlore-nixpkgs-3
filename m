From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ensure dbus detects new services
Date: Wed, 01 Feb 2017 10:46:57 +0000
Message-ID: <20871.c276626953@nixpkgs.nixlore.dev>
In-Reply-To: <20871@nixpkgs.nixlore.dev>
References: <20871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20871#issuecomment-276626953
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel that `/etc` is a good enough place for this -- I have an impression that we use it not only for files that we can't change path to but also for situations just like that when we want to reload service without a restart. However I don't have any specific service example to back this off the top of my head and it may be that my impression is faulty.

Anyway, in this case `/etc/dbus-1` seems better to be retained because Xfce starts dbus daemon by itself (#22302). There may be other places where it's started like this -- `/etc/dbus-1` should help because it's a standard path and D-Bus uses it without any command line flags. I can make the patch if it's okay -- what do you think?
