From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diod: fix service
Date: Sat, 06 Sep 2014 10:12:29 +0000
Message-ID: <3977.c54708386@nixpkgs.nixlore.dev>
In-Reply-To: <3977@nixpkgs.nixlore.dev>
References: <3977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3977#issuecomment-54708386
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the default port when enabled should be 564 (as stated in the diod manpage).

exports can not only be things like `"/path/to/somewhere"`, but also `"ctl"` or `"{ path=\"/path\", opts=\"ro\" }"`, so str is the appropriate type.

The Daemon was started, but systemd lost control over it since it was forking, so I added the `-f` flag to keep it from doing that and stay in the foreground and attached to systemd.

Finally I added the needed capabilities so it doesn't have to run as root but still is able to bind the default 9p port.
