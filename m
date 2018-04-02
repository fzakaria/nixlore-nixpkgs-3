From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: owncloud-client and nextcloud-client prompt for password despite that the keyring is unlocked
Date: Mon, 02 Apr 2018 13:31:27 +0000
Message-ID: <38266.c377929596@nixpkgs.nixlore.dev>
In-Reply-To: <38266@nixpkgs.nixlore.dev>
References: <38266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38266#issuecomment-377929596
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It uses `qtkeychain` which should support `libsecret`, even though it is not linked against it. Maybe libsecret needs to be added to `LD_LIBRARY_PATH` like `nextcloud-client` does with the deprecated `libgnome-keyring`?
