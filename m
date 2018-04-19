From: "ivantomac" <ivantomac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rhythmbox crashes and missing plugins
Date: Thu, 19 Apr 2018 10:43:15 +0000
Message-ID: <31155.c382690645@nixpkgs.nixlore.dev>
In-Reply-To: <31155@nixpkgs.nixlore.dev>
References: <31155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31155#issuecomment-382690645
X-GitHub-Login: ivantomac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just run into the issue (on NixOS 18.03) where Rhythmbox couldn't import a bunch of files due to missing codecs and installing additional GStreamer plugins didn't seem to help.

Adding the following to `~/.xprofile` and restarting the X11 session seems to be a workaround until this is properly fixed:

```bash
export GST_PLUGIN_PATH=/nix/var/nix/profiles/system/sw/lib/gstreamer-1.0
```

This assumes required GStreamer plugins are installed.
