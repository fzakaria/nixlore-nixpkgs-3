From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Programs run via systemd [user] services see substantially different environment
Date: Sun, 12 Apr 2015 15:06:44 +0000
Message-ID: <7329.c92077582@nixpkgs.nixlore.dev>
In-Reply-To: <7329@nixpkgs.nixlore.dev>
References: <7329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7329#issuecomment-92077582
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The quickest fix here is to call `systemctl --user import-environment` at login (or before starting the service), naming any variables you want your user units to inherit from the calling environment.
