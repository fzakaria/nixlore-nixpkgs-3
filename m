From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: warn if new release is out
Date: Sat, 20 Jan 2024 20:22:07 +0000
Message-ID: <20182.c1902256996@nixpkgs.nixlore.dev>
In-Reply-To: <20182@nixpkgs.nixlore.dev>
References: <20182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20182#issuecomment-1902256996
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some specific ideas:

* final commit marking it past support after the branch is EoL which adds a trace/warning during evaluation, with optout mechanism
* warning in nixos activation script if date is too far in the future (check against SUPPORT_END= date in `/etc/release`), with optout mechanism
