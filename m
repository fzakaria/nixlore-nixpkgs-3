From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ofono: crashes when OFONO_PLUGIN_PATH is unset due to patch
Date: Tue, 19 May 2020 17:14:18 +0000
Message-ID: <88178.c630958768@nixpkgs.nixlore.dev>
In-Reply-To: <88178@nixpkgs.nixlore.dev>
References: <88178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88178#issuecomment-630958768
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, loooks like this line should be `if (plugin_path) {`

https://github.com/NixOS/nixpkgs/blob/84cf00f98031e93f389f1eb93c4a7374a33cc0a9/pkgs/tools/networking/ofono/0001-Search-connectors-in-OFONO_PLUGIN_PATH.patch#L101
