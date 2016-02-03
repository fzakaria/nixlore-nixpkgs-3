From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: udev rules not triggered after activating a config?
Date: Wed, 03 Feb 2016 12:13:34 +0000
Message-ID: <12790.c179192094@nixpkgs.nixlore.dev>
In-Reply-To: <12790@nixpkgs.nixlore.dev>
References: <12790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12790#issuecomment-179192094
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not entirely true, only hwdb database is generated in the activation script. It would be good to reload udev daemon via `udevadm control -R` when new rules are added on switch -- this should also benefit hwdb database if #12724 is merged. I'll think on this.
