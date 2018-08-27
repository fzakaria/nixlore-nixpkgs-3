From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bootable NixOS ISOs not working (18.03.132847)
Date: Mon, 27 Aug 2018 06:38:01 +0000
Message-ID: <44888.c416129186@nixpkgs.nixlore.dev>
In-Reply-To: <44888@nixpkgs.nixlore.dev>
References: <44888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44888#issuecomment-416129186
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure you selected the correct device? Try `diskutil list` to get the list of all devices. Identify your USB drive and use the corresponding /dev/diskX instead of /dev/sda. Also you might need to call `sync` before restarting to flush the Filesystem buffers.
