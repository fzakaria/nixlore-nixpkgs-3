From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome: Fix the issue `Using the 'memory' GSettings backend issue`
Date: Sun, 23 Jul 2017 00:29:17 +0000
Message-ID: <26113.c317219664@nixpkgs.nixlore.dev>
In-Reply-To: <26113@nixpkgs.nixlore.dev>
References: <26113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26113#issuecomment-317219664
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @midchildan, I've been running this for a couple of days without issue, but I'm not sure what kind of results I should be seeing.

Do you remember what issue this resolved for you so that I can try it too?

I'm still seeing a lot of this in the journal:

```
$ journalctl -b 0 | grep -i gsettings
Jul 23 09:53:13 ayanami gsettings[1152]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
Jul 23 09:53:15 ayanami .gnome-shell-wr[1197]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
Jul 23 09:53:16 ayanami .evolution-sour[1229]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
Jul 23 09:53:16 ayanami .mission-contro[1250]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
Jul 23 09:53:17 ayanami .gnome-shell-ca[1225]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
Jul 23 09:53:19 ayanami .evolution-cale[1359]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
Jul 23 09:53:21 ayanami ..syncthing-gtk[1328]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
Jul 23 09:53:21 ayanami .electron-wrapp[1335]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
Jul 23 09:53:22 ayanami .evolution-cale[1558]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
Jul 23 09:53:22 ayanami .evolution-addr[1571]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
Jul 23 09:53:23 ayanami .evolution-addr[1610]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
Jul 23 09:53:32 ayanami .gnome-contacts[1674]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
Jul 23 09:53:32 ayanami .evolution-addr[1829]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
Jul 23 09:53:36 ayanami firefox[1912]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
Jul 23 09:53:57 ayanami Web Content[2029]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
```

And things like changing the wallpaper have no effect (that was an issue before this PR though 😝 ).

Edit: when I say running for a couple of days, I mean that I did exactly this: https://github.com/NixOS/nixpkgs/pull/26113#issuecomment-315640317
