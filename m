From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] S6
Date: Mon, 25 Aug 2014 22:55:23 +0000
Message-ID: <3725.c53348867@nixpkgs.nixlore.dev>
In-Reply-To: <3725@nixpkgs.nixlore.dev>
References: <3725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3725#issuecomment-53348867
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker Specifically, s6 includes [s6-log](http://skarnet.org/software/s6/s6-log.html) which I use (on osx and linux) to log to a rotated, per-service logfile.

More generally, s6 (and all daemontools spinoffs) connects each service to a logger such that stdout of the service appears on stdin of the logger, which can be any arbitrary program (s6-log is just one possibility).

I'm not sure what you mean by log aggregation; are you referring to logs from N application servers being aggregated into a single log? There is no specific support for something like that, as far as I know.
