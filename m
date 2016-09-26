From: "wlhlm" <wlhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use machinectl shell for nixos-container run/root-login instead of nsenter+su
Date: Mon, 26 Sep 2016 07:25:31 +0000
Message-ID: <18825.c249497692@nixpkgs.nixlore.dev>
In-Reply-To: <18825@nixpkgs.nixlore.dev>
References: <18825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18825#issuecomment-249497692
X-GitHub-Login: wlhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it currently stands, `machinectl shell` (and `systemd-run` for that matter) does not forward the exit code of the process that was run inside the container. This somewhat limits the usefulness of `nixos-container run` inside of a script.

I have submitted systemd/systemd#4215 for this.

Also, I noticed that `machinectl shell` [still creates a transient unit](https://github.com/systemd/systemd/blob/f15461b2b234c178ecbbc18defaef0032a9b3431/src/machine/machine-dbus.c#L721) in the depths of systemd code. So my comment above about performance is invalid.
