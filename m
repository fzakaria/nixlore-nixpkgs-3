From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: limit size of systemd journal to 256M by default
Date: Fri, 09 May 2014 08:04:00 +0000
Message-ID: <2539.c42642277@nixpkgs.nixlore.dev>
In-Reply-To: <2539@nixpkgs.nixlore.dev>
References: <2539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2539#issuecomment-42642277
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if it could be because I have lots of `.journal~` files, which are supposed to come from crashed system runs. _(I have more crashes than clean shutdowns, because I rarely shut down instead of suspending to disk/RAM.)_

I also have zlib compression on by default, which would complicate direct addressing in large files, but I hope btrfs did some sane implementation, so they don't have to pass the whole file (they compress 128kB blocks IIRC).
