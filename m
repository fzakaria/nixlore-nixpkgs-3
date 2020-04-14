From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sound broken in Firefox 72 (ALSA)
Date: Tue, 14 Apr 2020 15:11:01 +0000
Message-ID: <79310.c613500518@nixpkgs.nixlore.dev>
In-Reply-To: <79310@nixpkgs.nixlore.dev>
References: <79310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79310#issuecomment-613500518
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, btw it's possibile to avoid installing pulseaudio by running firefox with apulse. Copying this from the Gentoo wiki

>Alsa-only systems might work around this limitation by using media-sound/apulse. For this to work you'll need to modify Firefox sandbox settings by going to about:config and adding `/dev/snd/` (note the trailing slash) to `security.sandbox.content.write_path_whitelist` option.
>
>If you're storing ALSA settings in /home, also, be sure to add `/home/<username>/.asoundrc` to the `security.sandbox.content.write_path_whitelist` option. Whitelist path could be separated by comma.
>
>Since around Firefox 58 there is additional modification needed to work around seccomp sandbox: `security.sandbox.content.syscall_whitelist = 16`
>
>Now you can go ahead and create alias for running firefox through apulse:
>
>`$ alias firefox='apulse firefox-bin'`
