From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add udev rules for Ledger devices
Date: Thu, 16 Aug 2018 05:48:14 +0000
Message-ID: <39950.c413433151@nixpkgs.nixlore.dev>
In-Reply-To: <39950@nixpkgs.nixlore.dev>
References: <39950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39950#issuecomment-413433151
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For some reason, trying out your rules on my NixOS doesn't work. It only works if I explicitly set OWNER="cmcdragonkai".

Possibly `getfacl /dev/hidraw*` could help debug. (Should be able to see `user:cmcdragonkai:rw-`?)
