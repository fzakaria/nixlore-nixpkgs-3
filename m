From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nscd service: run in foreground so we can avoid the ugly postStart hack
Date: Fri, 22 Apr 2016 09:25:06 +0000
Message-ID: <14881.c213351209@nixpkgs.nixlore.dev>
In-Reply-To: <14881@nixpkgs.nixlore.dev>
References: <14881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14881#issuecomment-213351209
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But does `nscd` do systemd startup notification? If not, `nscd.service` will reach a "started" state before the daemon is ready to accept connections. IIRC, that was the reason not to use `-F`.
