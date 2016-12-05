From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hid_apple kernel module parameters not working
Date: Mon, 05 Dec 2016 09:23:56 +0000
Message-ID: <20906.c264804344@nixpkgs.nixlore.dev>
In-Reply-To: <20906@nixpkgs.nixlore.dev>
References: <20906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20906#issuecomment-264804344
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Figured out how to manually unload / load the module (`sudo modprobe -r hid_apple && sudo modprobe hid_apple`).

After running this command the keyboard mappings are correct, and the module parameters are applied (correct values shown in `/sys/module/hid_apple/parameters`)
