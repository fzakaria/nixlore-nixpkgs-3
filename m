From: "tenten8401" <tenten8401@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocserv: init at 0.12.1
Date: Sat, 07 Jul 2018 20:35:01 +0000
Message-ID: <42871.c403241407@nixpkgs.nixlore.dev>
In-Reply-To: <42871@nixpkgs.nixlore.dev>
References: <42871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42871#issuecomment-403241407
X-GitHub-Login: tenten8401
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, so I tested this and I've found 2 problems so far.
1) It doesn't seem to automatically start the systemd service, resulting in me having to enable it manually, even after setting enable = true;
2) There's no support for PAM or RADIUS authentication, I could only get "plain" to work. It may be missing dependencies when building.

Looks like it may be missing the freeradius client, possibly oath-toolkit for one-time passwords, and I'm not sure what for PAM.

Found this on the ocserv website for Gentoo, but figured it might help in this situation:
![image](https://user-images.githubusercontent.com/6174343/42414668-f418fe9e-8207-11e8-90cc-fad9681eaf33.png)
