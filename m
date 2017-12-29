From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restarting nginx hangs forever
Date: Fri, 29 Dec 2017 16:08:10 +0000
Message-ID: <33172.c354464891@nixpkgs.nixlore.dev>
In-Reply-To: <33172@nixpkgs.nixlore.dev>
References: <33172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33172#issuecomment-354464891
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I am suspecting that there is a race condition between nixops or `switch-configuration` that leaves the systemd unit file empty (or without `ExecStart` line or something like that), maybe because of non-atomic file writes, and as a result systemd issues its `Current command vanished from the unit file, execution of the command list won't be resumed.` and doesn't start the unit again, even if the unit file is written completely a little bit later.

[Here](https://github.com/systemd/systemd/blob/3a4f3e423d7c330499dedf96eae55c4a80af543c/src/core/service.c#L2537) is the systemd code that issues this warning.
