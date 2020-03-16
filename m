From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Munin: ability to use plugins from munin-contrib
Date: Mon, 16 Mar 2020 17:41:43 +0000
Message-ID: <17895.c599672073@nixpkgs.nixlore.dev>
In-Reply-To: <17895@nixpkgs.nixlore.dev>
References: <17895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17895#issuecomment-599672073
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, only the core munin plugins are (contrib is a separate and much more eclectic repo) and I was in a hurry and already had munin-contrib checked out in /usr/src, so I added a feature to load arbitrary munin plugins, pointed that at my local checkout and concluded that was good enough for the moment.

Once munin-contrib is packaged it means that stuff like this:

    extraAutoPlugins = [
      /usr/src/munin-contrib/plugins/zfs
    ];

gets replaced with this:

    extraAutoPlugins = [
      ${pkgs.munin-contrib}/plugins/zfs
    ];

while still letting users who have written their own plugins outside contrib reference them directly in `extraPlugins` and `extraAutoPlugins`.

I don't think munin-contrib needs any sort of installation procedure, it's just fetch+unpack, so I may see if I can get it packaged soon. It should be an easy review so hopefully it doesn't languish unmerged for _too_ long and then we can close this.
