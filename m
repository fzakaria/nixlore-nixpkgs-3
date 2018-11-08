From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to start docker service on nix vagrant VM
Date: Thu, 08 Nov 2018 15:04:32 +0000
Message-ID: <49904.c437027341@nixpkgs.nixlore.dev>
In-Reply-To: <49904@nixpkgs.nixlore.dev>
References: <49904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49904#issuecomment-437027341
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `nix-shell -p docker` you don't "start" docker, you simply install the package into a simple environment in your user environment, but the docker daemon is not running.

May I ask which box you're running on Vagrant? If it's actually NixOS, you can add `virtualisation.docker.enable= true` to your NixOS configuration :)

Feel free to ping me if you need further assistance.
