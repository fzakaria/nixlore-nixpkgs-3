From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS system: non-ZFS filesystems not mounting
Date: Wed, 06 May 2020 19:45:35 +0000
Message-ID: <85875.c624852290@nixpkgs.nixlore.dev>
In-Reply-To: <85875@nixpkgs.nixlore.dev>
References: <85875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85875#issuecomment-624852290
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well this is embarrassing... it turns out my `/boot` partition wasn't mounting so all new system profiles were going to a `/boot` directory that always got ignored.  I used this system headless so I never got to see the GRUB menu which would have clued me in.  The final clue was that I noted my kernel was 4.19 on NixOS-20.03... that's not right!

Anyway, I apologize for the wild goose chase and thank you for your patience.  I have applied that last tip to solving other real problems so I have learned something from this.
