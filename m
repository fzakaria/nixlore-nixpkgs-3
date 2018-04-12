From: "brainrake" <brainrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prosody: add dataDir option
Date: Thu, 12 Apr 2018 01:33:33 +0000
Message-ID: <38643.c380646421@nixpkgs.nixlore.dev>
In-Reply-To: <38643@nixpkgs.nixlore.dev>
References: <38643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38643#issuecomment-380646421
X-GitHub-Login: brainrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gnidorah the parent directory of `dataDir` needs to be created and have permissions (eg. `o+rx` if the owner and group is root) for the prosody user to be able to access it. Good point, `/var/run` might be a better location for the PIDfile. I'll fix the PID file location.
