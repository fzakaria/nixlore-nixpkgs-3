From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd user-units can't be easily enabled/disabled per user
Date: Wed, 06 Sep 2017 18:30:31 +0000
Message-ID: <21460.c327573632@nixpkgs.nixlore.dev>
In-Reply-To: <21460@nixpkgs.nixlore.dev>
References: <21460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21460#issuecomment-327573632
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently tried sddm and this issue bit me.  All user services started for the sddm user, and continued to run even after I logged in.  This kept the same services from starting for my user account due to `DISPLAY` (compton) and ports already in use (mpd), etc.

Can we create systemd user target that is started when "real" users log in and have all NixOS user services use `partOf` to depend on this new target?
