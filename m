From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-optimise.timer empty
Date: Mon, 17 Oct 2016 14:26:15 +0000
Message-ID: <19610.c254222732@nixpkgs.nixlore.dev>
In-Reply-To: <19610@nixpkgs.nixlore.dev>
References: <19610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19610#issuecomment-254222732
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the cause is that the nix-optimise module generates a systemd unit unconditionally, but a proper timer is only generated if the service is set to run automatically (false by default).
