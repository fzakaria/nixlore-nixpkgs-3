From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddclient module: fix module
Date: Thu, 26 Feb 2015 16:59:49 +0000
Message-ID: <6448.c76217543@nixpkgs.nixlore.dev>
In-Reply-To: <6448@nixpkgs.nixlore.dev>
References: <6448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6448#issuecomment-76217543
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually when forking, daemons do not log to stdout. Systemd benefits from stdout logging if the software doesn't use syslog but it's own log. Also tracing the PID is easier. Don't know specifically about ddclient. But certainly nowadays the pattern is: just make the master process run in foreground, and let the supervisor take care of daemonization and logging.
