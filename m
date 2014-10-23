From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xfce mixer applet does not work
Date: Thu, 23 Oct 2014 11:40:46 +0000
Message-ID: <4563.c60226706@nixpkgs.nixlore.dev>
In-Reply-To: <4563@nixpkgs.nixlore.dev>
References: <4563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4563#issuecomment-60226706
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like PATH doesn't change anything, at least. I'm testing it like this:
(xfce4mixer installed with systemPackages)

```
> cat $(which xfce4-mixer)
> export GST_PLUGIN_SYSTEM_PATH=... (from former output)
> killall xfce4-panel
> xfce4-panel
```
