From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The generated wpa_supplicant.conf should not be world-readable
Date: Wed, 29 Sep 2021 11:42:48 +0000
Message-ID: <87829.c930098309@nixpkgs.nixlore.dev>
In-Reply-To: <87829@nixpkgs.nixlore.dev>
References: <87829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87829#issuecomment-930098309
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#134618 now provides a way to avoid leaking secrets to all local users.
Essentially the real `wpa_supplicant.conf` (the one including secrets and used by the daemon) will be protected by requiring root for read access, while the generated one (which shouldn't contain sensitive information) will remain world-readable.
