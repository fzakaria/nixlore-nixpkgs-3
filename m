From: "djahandarie" <djahandarie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: supplicant service doesn't restart on resume
Date: Wed, 05 Dec 2018 19:49:55 +0000
Message-ID: <51582.c444621062@nixpkgs.nixlore.dev>
In-Reply-To: <51582@nixpkgs.nixlore.dev>
References: <51582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51582#issuecomment-444621062
X-GitHub-Login: djahandarie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I confirmed this hypothesis is correct via systemd debug logs:
> Given this description, I would guess that the post-resume.target is stopping on resume, and that stop gets propagated to supplicant, which causes it to stop, instead of restart.


So,

1. Removing the PartOf would at least prevent it from stopping on resume
2. We may not even need to restart on resume, it's quite likely wpa_supplicant will work just fine without that, since it notices the interface going away and coming back, which should be enough for it to reassociate quickly.
