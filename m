From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst-plugins-bad: consider disabling zbar by default
Date: Thu, 09 Apr 2020 20:40:40 +0000
Message-ID: <84845.c611742233@nixpkgs.nixlore.dev>
In-Reply-To: <84845@nixpkgs.nixlore.dev>
References: <84845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84845#issuecomment-611742233
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I was hit by this again last week. Splitting the derivation at our side is probably the only way. Or maybe we could ask upstream if they would be amenable to making the individual parts buildable separately while depending on the zbar library from system. Last time I was annoyed by this in September, I even started [porting](https://github.com/jtojnar/zbar/tree/meson) the project to Meson to facilitate this.

Until then I am fine with disabling zbar by default. Only thing depending on it I am aware of is `gnome-keysign`.
