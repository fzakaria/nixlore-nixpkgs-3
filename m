From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smplayer: 19.5.0 -> 19.10.0
Date: Sun, 03 Nov 2019 14:05:36 +0000
Message-ID: <72660.c549139754@nixpkgs.nixlore.dev>
In-Reply-To: <72660@nixpkgs.nixlore.dev>
References: <72660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72660#issuecomment-549139754
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes. But the default would need to be in propagatedBuildInputs and I suppose it wasn't done before because we didn't want to "force" one or the other into users' profiles.

I don't think putting mpv or mplayer in the buildInputs is going to do anything. It's probably looking for a binary `mpv` or `mplayer` in the PATH at runtime. So, it would have to be wrapped.
