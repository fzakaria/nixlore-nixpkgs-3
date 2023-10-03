From: "ChanceHarrison" <ChanceHarrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotifyd service doesn't work
Date: Tue, 03 Oct 2023 21:38:58 +0000
Message-ID: <71362.c1745767712@nixpkgs.nixlore.dev>
In-Reply-To: <71362@nixpkgs.nixlore.dev>
References: <71362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71362#issuecomment-1745767712
X-GitHub-Login: ChanceHarrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made the change in my config that @flokli suggested, and it worked for a little bit, but I'm still getting frequent service crashes:
```
spotifyd[232705]: Failed to create secure directory (//.config/pulse): Read-only file system
spotifyd[232705]: Audio Sink Error Connection Refused: <PulseAudioSink> Connection refused
systemd[1]: spotifyd.service: Main process exited, code=exited, status=1/FAILURE
```
Once the service restarts, any attempts to connect to the device result in another crash with the same error.

Even when it was working, the logs frequently included:
```
spotifyd[229817]: Failed to create secure directory (//.config/pulse): Read-only file system
spotifyd[229817]: Failed to load cookie file from cookie: Read-only file system
```I'm not sure how to go about troubleshooting why sometimes the PA server supposedly refuses the connection (there are no related logs in the system journal) or why `spotifyd` continuously complains about being unable to create a pulse config directory or read a pulse cookie (it apparently doesn't know that anonymous auth is enabled).

I can only assume that there is still some lingering issue related to the service being run with `DynamicUser=yes`. But maybe the issue is specific to my setup? I can try to make a minimal, reproducible example if that would be helpful...

I would love to find a solution that avoids getting stuck in a crash-loop state that doesn't involve switching to a user service or disabling `DynamicUser`.

If anyone has any advice/suggestions to share, I would be quite grateful!
