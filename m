From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg logs are lost with SDDM
Date: Tue, 30 Aug 2016 17:19:08 +0000
Message-ID: <18034.c243512944@nixpkgs.nixlore.dev>
In-Reply-To: <18034@nixpkgs.nixlore.dev>
References: <18034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18034#issuecomment-243512944
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is upstream-related, sddm still does not support this. I'd say to wait a bit for https://github.com/sddm/sddm/issues/539

If it is an issue for you, just re-enable `/var/log/Xorg.log` by overriding the `logfile` flag in `services.xserver.displayManager.xserverArgs`
