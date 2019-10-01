From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightlocker: broken on second lock activation with systemd 243
Date: Tue, 01 Oct 2019 13:34:32 +0000
Message-ID: <69399.c537038563@nixpkgs.nixlore.dev>
In-Reply-To: <69399@nixpkgs.nixlore.dev>
References: <69399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69399#issuecomment-537038563
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting the exact output on my system currently with latest commits. Though perhaps they cause this different behavior we observed, the reporter at https://github.com/the-cavalry/light-locker/issues/146 seems to clearly be using `1.8.0` as I can create their output by using that version. And that version doesn't appear to have issues with `gs_grab_grab_root`, perhaps that's an issue with the GObject syntax rewrites.

I find it particularly interesting that reverting https://github.com/systemd/systemd/commit/3b92c086a8d5338e2164ffa0ae48b3d03d10cfb5 eliminates the issue.
