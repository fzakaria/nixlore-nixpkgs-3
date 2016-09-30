From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: logToJournal breaks when journald is stopped and started
Date: Fri, 30 Sep 2016 13:20:30 +0000
Message-ID: <16096.c250742487@nixpkgs.nixlore.dev>
In-Reply-To: <16096@nixpkgs.nixlore.dev>
References: <16096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16096#issuecomment-250742487
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any idea why running `systemd-cat` in one terminal, then `systemctl restart systemd-journal` in another does not break the `systemd-cat` in the first process? A minimal example would be helpful to see what exactly causes the error. Imo the desktop-/window-manager should log to the journal itself, so our systemd-cat is only useful for our `xsession.script`, right?
