From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mopidy is broken
Date: Thu, 07 Dec 2017 18:19:41 +0000
Message-ID: <32234.c350051465@nixpkgs.nixlore.dev>
In-Reply-To: <32234@nixpkgs.nixlore.dev>
References: <32234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32234#issuecomment-350051465
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can tell `mopidy` tries to discover all installed plugins (e.g. `mopidy-soundcloud`) and imports them: https://github.com/mopidy/mopidy/blob/develop/mopidy/ext.py#L199
Each extension provides an entry point: https://github.com/mopidy/mopidy-soundcloud/blob/master/setup.py#L34

My best guess would be that it just needs them within the `PYTHONPATH`. No binaries are being installed by them (that are relevant for core behavior as far as I can tell)
