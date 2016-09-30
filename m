From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: logToJournal breaks when journald is stopped and started
Date: Fri, 30 Sep 2016 14:45:01 +0000
Message-ID: <16096.c250763098@nixpkgs.nixlore.dev>
In-Reply-To: <16096@nixpkgs.nixlore.dev>
References: <16096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16096#issuecomment-250763098
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the main reason for stopping the socket is to ensure the (old) service doesn't get restarted via the socket before we've switched to the new configuration (which would prevent the subsequent start from doing anything). So yeah, in the case of `stopIfChanged = false`, stopping the socket is unnecessary.

Does look like a bug at line 227.
