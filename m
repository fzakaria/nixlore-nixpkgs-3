From: "Robertof" <Robertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-ext4-fs: always allow execution of resize2fs
Date: Thu, 30 Apr 2020 08:58:40 +0000
Message-ID: <86366.c621706915@nixpkgs.nixlore.dev>
In-Reply-To: <86366@nixpkgs.nixlore.dev>
References: <86366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86366#issuecomment-621706915
X-GitHub-Login: Robertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@misuzu thanks! I didn't see that PR, and I think it's definitely the right long-term solution. I had many issues with `cptofs` so getting rid of it is definitely going to be beneficial (also because it got to 8 GiB of RAM usage in my case, which is absurd).

I think `resize2fs` will be happy if executed immediately after `mkfs.ext4` so this probably won't be required anymore after that is merged.

(if you got two notifications for this, apologies, my fault -- I forgot to switch to the personal account)
