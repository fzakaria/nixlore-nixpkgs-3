From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos system-activation: support activation scripts run in a user context
Date: Fri, 05 Oct 2018 02:02:36 +0000
Message-ID: <47842.c427223915@nixpkgs.nixlore.dev>
In-Reply-To: <47842@nixpkgs.nixlore.dev>
References: <47842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47842#issuecomment-427223915
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, probably because ```systemctl --user daemon-reload``` hasn't run yet. A slight variation of this, is instead of touching the file, that we simply activate ```nixos-activation.service``` in ```switch-to-configuration.pl``` after running daemon-reload.
