From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could not connect to wpa_supplicant: (nil) - re-trying
Date: Sat, 22 Aug 2020 19:18:21 +0000
Message-ID: <59959.c678681134@nixpkgs.nixlore.dev>
In-Reply-To: <59959@nixpkgs.nixlore.dev>
References: <59959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59959#issuecomment-678681134
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been keeping my WIFI passwords in `/etc/wpa_supplicant.conf`, but also used `userControlled.enable = true`. Unfortunately, the changes from https://github.com/NixOS/nixpkgs/commit/71ea6a9a41f1340e6821812f8b7e331072dbd020 unexpectedly broke my setup without warning. Can we make it so, that either `/etc/wpa_supplicant.conf` is used, if present, or warn if present but unused due to generated config?
