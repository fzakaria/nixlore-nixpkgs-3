From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Basename of current directory goes into derivation
Date: Mon, 03 Apr 2017 00:41:50 +0000
Message-ID: <24575.c291026952@nixpkgs.nixlore.dev>
In-Reply-To: <24575@nixpkgs.nixlore.dev>
References: <24575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24575#issuecomment-291026952
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~OK I have a workaround!~~ **Doesn't work, see below**

Make symlink to the directory itself: `ln -s . code`.

And then use `filterSource mypredicate ./code` instead of `filterSource mypredicate ./.`.

That way, the basename will be `code`, independent of what the parent dir's basename is.

**EDIT:** Wait, this fixes the derivation, but breaks my build, because `filterSource` doesn't actually follow symlinks.
