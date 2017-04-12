From: "techhazard" <techhazard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add disk type storage to libvirt
Date: Wed, 12 Apr 2017 10:54:55 +0000
Message-ID: <24822.c293542613@nixpkgs.nixlore.dev>
In-Reply-To: <24822@nixpkgs.nixlore.dev>
References: <24822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24822#issuecomment-293542613
X-GitHub-Login: techhazard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it last night, and it seems to work. I did have to reformat the pool manually in `virsh` with  `pool-create-as hdd disk --source-dev /dev/sda --target /dev --overwrite` because my old pool was corrupt. After that it worked!
