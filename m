From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-vconsole-setup.service seems to get started after every switch
Date: Fri, 24 Feb 2017 16:08:17 +0000
Message-ID: <23118.c282330234@nixpkgs.nixlore.dev>
In-Reply-To: <23118@nixpkgs.nixlore.dev>
References: <23118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23118#issuecomment-282330234
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin Nope, it was there for all time. I'm actually not sure why did it start to behave like this now -- the only recent change was setting `/dev/tty1` in 0c81594a29d99d9ee9c9c88c680340d56823cfb2 which shouldn't make it worse. https://github.com/NixOS/nixpkgs/commit/6c11d9dd55b7dab91fe54ab17f739df74f9b4b2c shouldn't be an issue too -- it essentially only adds an additional restart trigger.
