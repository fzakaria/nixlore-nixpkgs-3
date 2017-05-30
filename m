From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Testing `nixos-rebuild switch`
Date: Tue, 30 May 2017 09:06:16 +0000
Message-ID: <20886.c304818942@nixpkgs.nixlore.dev>
In-Reply-To: <20886@nixpkgs.nixlore.dev>
References: <20886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20886#issuecomment-304818942
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more datapoint for such tests - https://stackoverflow.com/questions/44220338/taskserver-fails-to-start-on-nixos

The test should:
- set NixOS version previous before stable
- start an instance of a service
- rebuild NixOS against stable
- check that service was restarted and works. If it wasn't restarted, reboot machine and check it works
- rebuild NixOS against unstable/master
- check that service was restarted and works. If it wasn't restarted, reboot machine and check it works
