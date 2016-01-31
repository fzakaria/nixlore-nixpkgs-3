From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Sonata music player (MPD client)
Date: Sun, 31 Jan 2016 15:33:47 +0000
Message-ID: <12720.c177527899@nixpkgs.nixlore.dev>
In-Reply-To: <12720@nixpkgs.nixlore.dev>
References: <12720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12720#issuecomment-177527899
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to you all! This was like so many stuff also on my TODO-list. ;)

There seems to be one issue, though. When starting sonata, this message is displayed:

```
GLib-GIO-Message: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
```

This usually means that dconf is not available but sonata does seem to persist the configuration so I'm not sure if we need to fix that. If you use `wrapGAppsHook` most of the environment variables you wrap manually will be wrapped automatically like GIO_EXTRA_MODULES for dconf.
