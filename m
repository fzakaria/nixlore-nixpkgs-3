From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/buildFHSEnv: /etc/localtime symlink to /.host-etc/localtime hides the zone name, so Java falls back to GMT
Date: Fri, 01 Jan 2027 05:10:08 +0000
Message-ID: <610050.c8273673604@nixpkgs.nixlore.dev>
In-Reply-To: <610050@nixpkgs.nixlore.dev>
References: <610050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610050#issuecomment-8273673604
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101051008.gs-QrOs-wOC6AkJZViNI9-FFReDqFwhaWkQL9IOylnc@z>

Well, given the documentation in `man 5 localtime`, it seems like we need to fix the `/etc/localtime` symlink to be direct whatever the case... much as I don't want to add another special case to this code, it's a better solution as it makes the buildFHSEnv environment match standards (as well the host's environment) better. Java may happen to have a fallback, but that's not actually a documented option for the interface in question.

> as localtime is not technically required to be a symlink,

Actually, according to `man 5 localtime`, it absolutely *is* required to be a symlink:

```
Because the timezone identifier is extracted from the symlink target name of /etc/localtime, this file may not be a normal file or hardlink.
```
