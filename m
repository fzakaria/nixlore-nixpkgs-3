From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm: cannot login
Date: Mon, 09 Jul 2018 06:04:48 +0000
Message-ID: <43241.c403369217@nixpkgs.nixlore.dev>
In-Reply-To: <43241@nixpkgs.nixlore.dev>
References: <43241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43241#issuecomment-403369217
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a PR some time ago that was supposed to address this (it was merged) that would simply clear out the directory on start but it looks like that didn't do the trick. I don't remember which. IMHO, the proper way to handle this is something like this:

```nix
systemd.tmpfiles.rules = [
  "e ${config.users.users.sddm.home}/.cache - - - 0"
];
```
