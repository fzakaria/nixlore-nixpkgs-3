From: "crasm" <crasm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling persistent user instance systemd
Date: Tue, 09 Dec 2025 10:48:24 +0000
Message-ID: <3702.c3631562225@nixpkgs.nixlore.dev>
In-Reply-To: <3702@nixpkgs.nixlore.dev>
References: <3702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3702#issuecomment-3631562225
X-GitHub-Login: crasm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was bit by lingering being default off when trying to use `systemd.user.tmpfiles.rules`. Trying to debug why the files weren't being created led me to note that `systemctl --user` failed with `Failed to connect to user scope bus via local transport: No such file or directory`. Enabling linger is the fix.
