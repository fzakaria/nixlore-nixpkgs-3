From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plymouth shows NixOS version only at shutdown, not at start (when GRUB is used)
Date: Mon, 28 Sep 2020 14:08:10 +0000
Message-ID: <59992.c700031094@nixpkgs.nixlore.dev>
In-Reply-To: <59992@nixpkgs.nixlore.dev>
References: <59992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59992#issuecomment-700031094
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because the Plymouth `label` plugin is missing from the initrd, along with a font with which to render the text. See #99011.
