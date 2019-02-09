From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Sat, 09 Feb 2019 03:56:20 +0000
Message-ID: <55413.c462010749@nixpkgs.nixlore.dev>
In-Reply-To: <55413@nixpkgs.nixlore.dev>
References: <55413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413#issuecomment-462010749
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My counter suggestion would be to make the user a dynamic systemd user by default, when the default `dataFolder` (i.e. `/var/lib/bitwarden_rs`) is used, removing the code defining a `bitwarden_rs` user/group, but still keep the `user` and `group` options available if someone wants to run and store the state under a different user/group.
