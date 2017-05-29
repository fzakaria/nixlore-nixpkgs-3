From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desktop-managers: Use a black BG as fallback
Date: Mon, 29 May 2017 05:42:27 +0000
Message-ID: <25101.c304576852@nixpkgs.nixlore.dev>
In-Reply-To: <25101@nixpkgs.nixlore.dev>
References: <25101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25101#issuecomment-304576852
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, there is no way to remove the feh dependency
nixos will iterate over every manager you have enabled, to detect if at least one doesn't set its own background, then add feh to do things for you

but the 'none' manager is always on, and doesn't support that, making the auto-detection always force feh in
