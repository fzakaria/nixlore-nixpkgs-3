From: "o-santi" <o-santi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus: Thumbnail generation fails
Date: Tue, 29 Apr 2025 14:14:22 +0000
Message-ID: <50494.c2839096945@nixpkgs.nixlore.dev>
In-Reply-To: <50494@nixpkgs.nixlore.dev>
References: <50494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50494#issuecomment-2839096945
X-GitHub-Login: o-santi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing a very similar error. For some reason, PNG thumbnails do not render correctly, and trying to debug it by running
```
G_MESSAGES_DEBUG=all NAUTILUS_DEBUG="All" nautilus -w
```
shows the following trace:
```
(org.gnome.Nautilus:204714): nautilus-thumbnails-DEBUG: 11:11:45.444: (Main Thread) Creating thumbnails thread
(org.gnome.Nautilus:204714): nautilus-thumbnails-DEBUG: 11:11:45.444: (Thumbnail Thread) Creating thumbnail: recent:///da552e243e23e2db81d845f96810dbba
(org.gnome.Nautilus:204714): nautilus-thumbnails-DEBUG: 11:11:45.444: (Thumbnail Thread) Creating thumbnail: recent:///9b88a1aee2016d0f5774a6e56810dbba
(org.gnome.Nautilus:204714): nautilus-thumbnails-DEBUG: 11:11:45.444: (Thumbnail Thread) Creating thumbnail: recent:///0d48ea685bae19cd812bbc2a6810dbba
(org.gnome.Nautilus:204714): nautilus-thumbnails-DEBUG: 11:11:45.444: (Thumbnail Thread) Creating thumbnail: recent:///2b96a75c25d7f9e67fa6a2ed6810dbba
(org.gnome.Nautilus:204714): nautilus-thumbnails-DEBUG: 11:11:45.444: (Thumbnail Thread) Creating thumbnail: recent:///aa9b565ec18b19cff378368a6810dbba
(org.gnome.Nautilus:204714): nautilus-thumbnails-DEBUG: 11:11:45.444: (Thumbnail Thread) Creating thumbnail: recent:///0d38200fc404ebe35e392a716810dbba
(org.gnome.Nautilus:204714): nautilus-thumbnails-DEBUG: 11:11:45.444: (Thumbnail Thread) Creating thumbnail: recent:///e6ac9de0747953a6ccbdc4f96810dbba
(org.gnome.Nautilus:204714): nautilus-thumbnails-DEBUG: 11:11:45.444: (Thumbnail Thread) Creating thumbnail: recent:///af699711fd9d68753acc50476810dbba
(org.gnome.Nautilus:204714): nautilus-thumbnails-DEBUG: 11:11:45.444: (Thumbnail Thread) Creating thumbnail: recent:///b6de43e0271eb4e389c9e1626810dbba
(org.gnome.Nautilus:204714): nautilus-thumbnails-DEBUG: 11:11:45.446: (Thumbnail Async Thread) Thumbnail failed: recent:///da552e243e23e2db81d845f96810dbba (Could not get path for URI 'recent:///da552e243e23e2db81d845f96810dbba')
(org.gnome.Nautilus:204714): nautilus-view-DEBUG: 11:11:45.446: Files changed in window (0x2fcb0bc0) recent:///
(org.gnome.Nautilus:204714): nautilus-file-DEBUG: 11:11:45.446: recent:///da552e243e23e2db81d845f96810dbba
(org.gnome.Nautilus:204714): nautilus-thumbnails-DEBUG: 11:11:45.446: (Thumbnail Async Thread) Thumbnail failed: recent:///9b88a1aee2016d0f5774a6e56810dbba (Could not get path for URI 'recent:///9b88a1aee2016d0f5774a6e56810dbba')
(org.gnome.Nautilus:204714): nautilus-view-DEBUG: 11:11:45.446: Files changed in window (0x2fcb0bc0) recent:///
(org.gnome.Nautilus:204714): nautilus-file-DEBUG: 11:11:45.446: recent:///9b88a1aee2016d0f5774a6e56810dbba
(org.gnome.Nautilus:204714): nautilus-thumbnails-DEBUG: 11:11:45.446: (Thumbnail Async Thread) Thumbnail failed: recent:///0d48ea685bae19cd812bbc2a6810dbba (Could not get path for URI 'recent:///0d48ea685bae19cd812bbc2a6810dbba')
(org.gnome.Nautilus:204714): nautilus-view-DEBUG: 11:11:45.446: Files changed in window (0x2fcb0bc0) recent:///
(org.gnome.Nautilus:204714): nautilus-file-DEBUG: 11:11:45.446: recent:///0d48ea685bae19cd812bbc2a6810dbba
(org.gnome.Nautilus:204714): nautilus-thumbnails-DEBUG: 11:11:45.446: (Thumbnail Async Thread) Thumbnail failed: recent:///2b96a75c25d7f9e67fa6a2ed6810dbba (Could not get path for URI 'recent:///2b96a75c25d7f9e67fa6a2ed6810dbba')
(org.gnome.Nautilus:204714): nautilus-view-DEBUG: 11:11:45.446: Files changed in window (0x2fcb0bc0) recent:///
(org.gnome.Nautilus:204714): nautilus-file-DEBUG: 11:11:45.446: recent:///2b96a75c25d7f9e67fa6a2ed6810dbba
(org.gnome.Nautilus:204714): nautilus-thumbnails-DEBUG: 11:11:45.446: (Thumbnail Async Thread) Thumbnail failed: recent:///aa9b565ec18b19cff378368a6810dbba (Could not get path for URI 'recent:///aa9b565ec18b19cff378368a6810dbba')
(org.gnome.Nautilus:204714): nautilus-view-DEBUG: 11:11:45.446: Files changed in window (0x2fcb0bc0) recent:///
(org.gnome.Nautilus:204714): nautilus-file-DEBUG: 11:11:45.446: recent:///aa9b565ec18b19cff378368a6810dbba
(org.gnome.Nautilus:204714): nautilus-thumbnails-DEBUG: 11:11:45.446: (Thumbnail Async Thread) Thumbnail failed: recent:///0d38200fc404ebe35e392a716810dbba (Could not get path for URI 'recent:///0d38200fc404ebe35e392a716810dbba')
```
I'm not a nautilus expert by any means so I'm not sure how to improve this error report.
