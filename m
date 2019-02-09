From: "M-Gregoire" <M-Gregoire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Home-assistant setup
Date: Sat, 09 Feb 2019 21:02:00 +0000
Message-ID: <55479.c462079147@nixpkgs.nixlore.dev>
In-Reply-To: <55479@nixpkgs.nixlore.dev>
References: <55479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55479#issuecomment-462079147
X-GitHub-Login: M-Gregoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okey, I finally got it working (and feel a bit dumb about the problem)!

I thought the firewall was disabled by default in NixOS but it's not, only port 22 is open if OpenSSH is enabled. Simply adding `networking.firewall.allowedTCPPorts = [ 8123 ];` fixed my problem.

Sorry about this long issue for such a problem. Thanks a lot for spending some of you time to help me :+1: .
