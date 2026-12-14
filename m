From: "PapayaJackal" <PapayaJackal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rspamd: disable allow_file_and_shm_inputs for workers
Date: Mon, 14 Dec 2026 20:26:08 +0000
Message-ID: <602421.c7712817812@nixpkgs.nixlore.dev>
In-Reply-To: <602421@nixpkgs.nixlore.dev>
References: <602421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602421#issuecomment-7712817812
X-GitHub-Login: PapayaJackal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214202608.lDbL2NRWVhgZUJmqFN1OpOOOZ9Ln-j3EoIdW_rHlpt0@z>

@LeSuisse 

I can't speak for every mailserver setup out there, but the way this is usually configured is that the MTA talks to the rspamd proxy worker over milter, which then passes the email to the controller worker via an HTTP request. With this change, the message is passed from proxy to controller in an HTTP POST body instead of a file path to shm - so rspamd does the right thing for them automatically.

Or have the worker listen on a unix socket instead of 127.0.0.1, in which case this option is ignored, and they get the old shm behavior regardless.

Or use the postfix integration (`services.rspamd.postfix.enable`) which scans the message directly in the milter proxy process and does not touch the controller worker at all.

Only things that submit mail directly to the controller worker over HTTP would break - I really don't think this is common.

The security benefit is huge.
