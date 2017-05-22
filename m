From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome 3 doesn't remember favorites
Date: Mon, 22 May 2017 01:31:12 +0000
Message-ID: <25906.c302978593@nixpkgs.nixlore.dev>
In-Reply-To: <25906@nixpkgs.nixlore.dev>
References: <25906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25906#issuecomment-302978593
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this on nixos-unstable. It seems that none of my Gnome Shell-related settings are actually being applied. Possibly related to #4415 ?

## Logs
```
May 22 09:06:59 misaki gsettings[1108]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:07:00 misaki .gnome-shell-wr[1152]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:07:13 misaki gsettings[1500]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:07:14 misaki .gnome-shell-wr[1552]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:07:15 misaki .evolution-sour[1564]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:07:15 misaki .mission-contro[1580]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:07:15 misaki .gnome-shell-ca[1560]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:07:16 misaki .goa-daemon-wra[1610]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:07:16 misaki .evolution-cale[1632]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:07:16 misaki .tracker-store-[1657]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:07:16 misaki .evolution-cale[1645]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:07:17 misaki .evolution-cale[1674]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:07:17 misaki .evolution-addr[1672]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:07:17 misaki .tracker-miner-[1647]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:07:17 misaki .tracker-extrac[1649]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:07:17 misaki .evolution-addr[1694]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:07:17 misaki .tracker-miner-[1655]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:07:17 misaki .tracker-miner-[1650]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:08:52 misaki .seahorse-wrapp[1872]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:08:53 misaki .gnome-contacts[1861]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:09:11 misaki .gnome-control-[1896]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:09:28 misaki .gnome-contacts[2029]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:09:28 misaki org.gnome.Shell.desktop[1552]: GLib-GIO-Message: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:12:14 misaki .seahorse-wrapp[2895]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:12:14 misaki .gnome-contacts[2885]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:14:18 misaki .seahorse-wrapp[3185]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:14:18 misaki .gnome-contacts[3166]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:14:33 misaki .gnome-control-[3223]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:15:13 misaki .gnome-contacts[3352]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:20:34 misaki .seahorse-wrapp[3770]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:20:35 misaki .gnome-contacts[3758]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:20:35 misaki org.gnome.Shell.desktop[1552]: GLib-GIO-Message: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:27:09 misaki .seahorse-wrapp[5077]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
May 22 09:27:10 misaki .gnome-contacts[5068]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
```

## Examples
### Favorites
configuration
![screenshot from 2017-05-22 09-13-26](https://cloud.githubusercontent.com/assets/7343721/26289189/b0a9c9f4-3ed8-11e7-951f-9d1edab7425b.png)
result
![screenshot from 2017-05-22 09-14-10](https://cloud.githubusercontent.com/assets/7343721/26289194/d04ee47e-3ed8-11e7-8b88-4e096346e5b3.png)
### Time Format
configuration
![screenshot from 2017-05-22 09-15-45](https://cloud.githubusercontent.com/assets/7343721/26289230/22231a22-3ed9-11e7-9585-11d15d6e6469.png)
result
![screenshot from 2017-05-22 09-14-39](https://cloud.githubusercontent.com/assets/7343721/26289236/2ce75c20-3ed9-11e7-9f2f-ef0e1df52c1c.png)
