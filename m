From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nscd service: run in foreground so we can avoid the ugly postStart hack
Date: Wed, 27 Apr 2016 03:25:21 +0000
Message-ID: <14881.c214960050@nixpkgs.nixlore.dev>
In-Reply-To: <14881@nixpkgs.nixlore.dev>
References: <14881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14881#issuecomment-214960050
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What matters is what units that depend on nscd expect. I've no idea if there are any units that currently interpret nscd being ready as "able to service requests right now", but if there are they could break if started at an inopportune time. EDIT: that is, if waiting for the socket to appear is insufficient to ensure readiness.
