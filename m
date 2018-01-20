From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl --user does not work
Date: Sat, 20 Jan 2018 10:16:09 +0000
Message-ID: <33451.c359161025@nixpkgs.nixlore.dev>
In-Reply-To: <33451@nixpkgs.nixlore.dev>
References: <33451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33451#issuecomment-359161025
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some further research and I think I found out what this is about.
When the network manager has an error on stratup, the whole systemd for the user is shutdown and fails.
The network manager on the other hand, does fail if for example a network device that it should ignore is not available at all. I think this is bonkers.
