From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add systemd unit boundBy option
Date: Sat, 28 Jul 2018 01:21:46 +0000
Message-ID: <43600.c408572695@nixpkgs.nixlore.dev>
In-Reply-To: <43600@nixpkgs.nixlore.dev>
References: <43600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43600#issuecomment-408572695
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg this was more of a problem than I thought. The main problem is that the current code uses nix to reverse the condition and then uses symlinks for requires/requiredby. I'll need to check the systemd docs if boundBy bindsTo relations can be added via symlinks.
