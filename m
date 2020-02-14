From: "krackout" <krackout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sound broken in Firefox 72 (ALSA)
Date: Fri, 14 Feb 2020 23:52:21 +0000
Message-ID: <79310.c586523427@nixpkgs.nixlore.dev>
In-Reply-To: <79310@nixpkgs.nixlore.dev>
References: <79310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79310#issuecomment-586523427
X-GitHub-Login: krackout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was suggested to try this:
create ~/.config/nixpkgs/overlays/firefox-alsa-overlay.nix

`self: super: {
  firefox = self.wrapFirefox (super.firefox-unwrapped.override
    { pulseaudioSupport = false;
      alsaSupport = true;
    });
}
`
I removed Firefox, garbage collected to clear everything, reinstall but still no sound.
