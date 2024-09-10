From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cron does not execute /etc/crontab
Date: Tue, 10 Sep 2024 06:12:07 +0000
Message-ID: <15373.c2339751180@nixpkgs.nixlore.dev>
In-Reply-To: <15373@nixpkgs.nixlore.dev>
References: <15373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15373#issuecomment-2339751180
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a note, since many here suggest writing/touching a test file in `/tmp`:

This is a common pitfall in such scenarios, since most systemd services nowadays might be configured with `PrivateTmp=yes`.
This results in files written to `/tmp` not being visible to regular users, since the corresponding service uses a private/namespaced `/tmp` whose actual content is then located in `/tmp/systemd-private-<Boot-ID>-<ServiceName>.service.<ID>`.

So you might end up with a cron successfully writing to `/tmp`, but you continue to assume it's not working, because you can't see the file there.
