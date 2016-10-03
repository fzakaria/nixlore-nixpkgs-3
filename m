From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot log in with GDM display manager to a (GNOME 3 session in a) new user account
Date: Mon, 03 Oct 2016 10:15:13 +0000
Message-ID: <19164.c251072117@nixpkgs.nixlore.dev>
In-Reply-To: <19164@nixpkgs.nixlore.dev>
References: <19164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19164#issuecomment-251072117
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexeymuranov unfortunately the journal is not complete because the test user does not have enough permissions. I suspect that the error is logged by X which is run as root.
Can you look at the full journal, e.g. `sudo journalctl -xb` or add user test to either `adm`, `wheel` or `systemd-journal` group?
and also check if there is something in `/var/log/X.0.log`?
