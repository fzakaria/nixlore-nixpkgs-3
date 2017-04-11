From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add aggregate job for a forthcoming nixpkgs-darwin-unstable channel
Date: Tue, 11 Apr 2017 13:33:10 +0000
Message-ID: <24799.c293263992@nixpkgs.nixlore.dev>
In-Reply-To: <24799@nixpkgs.nixlore.dev>
References: <24799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24799#issuecomment-293263992
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin that's very helpful. 

I see where the motivation comes from now, but I wonder if separating channels is still the right cure.

If a commit breaks Linux OR macOS channel update, it should just be reverted.

Having two channels will encourage breaking other platform, since it won't be blocking your platform.

I wonder if following is not good enough:

a) add more tests/packages required for channel to pass
b) using CI, pindown and revert commits that break a channel update
