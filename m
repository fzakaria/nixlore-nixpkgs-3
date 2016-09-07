From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gstreamer: Plugins are not found
Date: Wed, 07 Sep 2016 23:16:47 +0000
Message-ID: <10559.c245448395@nixpkgs.nixlore.dev>
In-Reply-To: <10559@nixpkgs.nixlore.dev>
References: <10559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10559#issuecomment-245448395
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like we still need _some_ solution to this; we're shipping stuff that _can't_ work:

```
mdorman@aching:~$ gst-play-1.0 foo
Failed to create 'playbin' element. Check your GStreamer installation.
```

That's with all the plugin packages and everything installed.  Add to the environment, though:

```
mdorman@aching:~$ GST_PLUGIN_SYSTEM_PATH_1_0=~/.nix-profile/lib/gstreamer-1.0 gst-play-1.0 foo
Press 'k' to see a list of keyboard shortcuts.
Now playing /home/mdorman/foo
ERROR Resource not found. for file:///home/mdorman/foo
ERROR debug information: gstfilesrc.c(530): gst_file_src_start (): /GstPlayBin:playbin/GstURIDecodeBin:uridecodebin0/GstFileSrc:source:
No such file "/home/mdorman/foo"
Reached end of play list.
```
