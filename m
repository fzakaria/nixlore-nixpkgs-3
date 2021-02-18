From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Thu, 18 Feb 2021 15:56:41 +0000
Message-ID: <65283.c781444594@nixpkgs.nixlore.dev>
In-Reply-To: <65283@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#issuecomment-781444594
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't a systemd-managed service, it's started via SSH per user (and then optionally persists), similar to tmux. There is a systemd component, but it's actually only there to clean up stale sessions, and isn't actually required for any functionality.
That said if someone want's to change the namespacing or move this around I wouldn't mind.
