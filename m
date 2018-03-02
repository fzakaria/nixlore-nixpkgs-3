From: "va1entin" <va1entin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox crashes some time after syncing files
Date: Fri, 02 Mar 2018 19:47:52 +0000
Message-ID: <31929.c370032799@nixpkgs.nixlore.dev>
In-Reply-To: <31929@nixpkgs.nixlore.dev>
References: <31929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31929#issuecomment-370032799
X-GitHub-Login: va1entin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@league Thanks for your comment. The "native" dropbox client is just unusable.
I've put your aliases into my configuration.nix but I am unable to install the actual dropbox daemon inside the container. When I run `docker exec -it dropbox dropbox start` it tells me that it needs to download the dropbox daemon first but the container restarts every 10 seconds or so, so I am unable to actually finish this process.

EDIT:
I found the issue myself. `~/Dropbox` and `~/.dropbox` must not be present, when starting the container with the alias above. Otherwise dropbox will continously crash and thus restart the container.

The error (logged to `/tmp/dropbox_error*.txt` inside the container) says:
<pre>Traceback (most recent call last):
  File "dropbox/client/main.pyc", line 6364, in main_startup
  File "dropbox/client/main.pyc", line 2456, in run
  File "dropbox/client/main.pyc", line 1461, in startup_low
  File "dropbox/client/main.pyc", line 1044, in safe_makedirs
  File "os.pyc", line 150, in makedirs
  File "os.pyc", line 150, in makedirs
  File "os.pyc", line 157, in makedirs
OSError: [Errno 13] Permission denied: '/home/val'</pre>
