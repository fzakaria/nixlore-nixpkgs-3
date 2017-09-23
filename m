From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.mysqlBackup: Backup job might break due to garbage collection
Date: Sat, 23 Sep 2017 16:10:17 +0000
Message-ID: <29031.c331646909@nixpkgs.nixlore.dev>
In-Reply-To: <29031@nixpkgs.nixlore.dev>
References: <29031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29031#issuecomment-331646909
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @fadenb, I'm a little confused because there is `crontab -l` in your example.
However this command would show the file `/var/cron/tabs/root` -- the root user crontab.

NixOS edits the file `/etc/crontab`.

I am testing with the following steps:
1. In a separate terminal, watch the output of `journalctl -u cron.service -f`
2. Edit `services.mysqlBackup.databases` setting in `configuration.nix`.
3. `nixos-rebuild switch`
4. Note the log output -- the text `RELOAD (/etc/crontab)` should appear.

Could it be possible that the root *user* crontab (this is separate from `/etc/crontab`) has accidentally gotten the above contents? I'm not sure how this might happen, but could you please clarify for me.
