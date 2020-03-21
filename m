From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No input devices available
Date: Sat, 21 Mar 2020 20:49:36 +0000
Message-ID: <80960.c602102898@nixpkgs.nixlore.dev>
In-Reply-To: <80960@nixpkgs.nixlore.dev>
References: <80960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80960#issuecomment-602102898
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse just one more thing: @calbrecht and I suspect some weird systemd-issue in his case. I'll try to make it reproducible during the next days (though I can't promise anything), but as we aren't sure what exactly caused (and fixed) this, I'd recommend to post the `pulseaudio`-log here after increasing the loglevel like this:

``` nix
{
  hardware.pulseaudio.extraConfig = ''
    set-log-level 4
  '';
}
```
