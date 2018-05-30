From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex: use buildFHSUserEnv
Date: Wed, 30 May 2018 21:36:00 +0000
Message-ID: <38767.c393327545@nixpkgs.nixlore.dev>
In-Reply-To: <38767@nixpkgs.nixlore.dev>
References: <38767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38767#issuecomment-393327545
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I had failed to cherry-pick both commits properly. When I do so, I'm back to basically getting zero useful output from the journal. This is literally all I get now:

```
May 30 14:35:03 chimera systemd[1]: Starting Plex Media Server...
May 30 14:35:03 chimera plex-pre-start[28065]: Preparing plugin directory.
May 30 14:35:03 chimera plex-pre-start[28065]: Removing old symlinks.
May 30 14:35:03 chimera plex-pre-start[28065]: Symlinking plugins.
May 30 14:35:03 chimera systemd[1]: Started Plex Media Server.
May 30 14:35:04 chimera systemd[1]: plex.service: Main process exited, code=exited, status=255/n/a
May 30 14:35:04 chimera systemd[1]: plex.service: Failed with result 'exit-code'.
May 30 14:35:04 chimera systemd[1]: plex.service: Service hold-off time over, scheduling restart.
May 30 14:35:04 chimera systemd[1]: plex.service: Scheduled restart job, restart counter is at 5.
May 30 14:35:04 chimera systemd[1]: Stopped Plex Media Server.
May 30 14:35:04 chimera systemd[1]: plex.service: Start request repeated too quickly.
May 30 14:35:04 chimera systemd[1]: plex.service: Failed with result 'exit-code'.
```
