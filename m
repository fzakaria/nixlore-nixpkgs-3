From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium plugins are broken
Date: Thu, 12 Jun 2014 12:33:08 +0000
Message-ID: <2799.c45885337@nixpkgs.nixlore.dev>
In-Reply-To: <2799@nixpkgs.nixlore.dev>
References: <2799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2799#issuecomment-45885337
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, confirmed not working with Google Talk plugin.

It does see the preload library:

```
$ lsof -p `pgrep -f chromium | head -1`|grep -i talk
lsof: WARNING: can't stat() fuse.gvfsd-fuse file system /run/user/20577/gvfs
  Output information may be incomplete.
chromium 391 wmertens  mem       REG               0,17             1616848 /nix/store/5a23g6lav006jsym80664y6sksnxamcj-google-talk-plugin-5.1.5.0/libexec/google/talkplugin/libpreload.so (path dev=0,22)
chromium 391 wmertens  349u      REG               0,36      3072   2742898 /home/wmertens/.config/chromium/Default/Local Storage/https_talkgadget.google.com_0.localstorage
```

If people with working plugins could provide the output of `lsof -p $(pgrep -f chromium | head -1)|grep -i talk` that'd be great.
