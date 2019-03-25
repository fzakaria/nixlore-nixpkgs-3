From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iputils: 20180629 -> 20190324
Date: Mon, 25 Mar 2019 11:18:15 +0000
Message-ID: <58215.c476153431@nixpkgs.nixlore.dev>
In-Reply-To: <58215@nixpkgs.nixlore.dev>
References: <58215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58215#issuecomment-476153431
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This likely will need a fix along the lines of the patch on #58224 in order to work w/musl. I'll ask upstream but if we could avoid breaking in the meantime that'd be great :).

Yes, I've included your patch for now - thanks for opening the upstream issue :)

I've also put `lipcap` in `nativeBuildInputs` because of the following:
```
setcap = find_program('setcap', '/usr/sbin/setcap', '/sbin/setcap', required : false)
```
which is not required but the build will fail when `setcap.path()` is an empty string.
Another alternative would be to add yet another patch (due to the sandbox setcap will fail anyway).

What do you think of this?

Edit: Saw that you've also added `libcap` to `nativeBuildInputs` in your PR.
