From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Containers with unified cgroup hierarchy are broken on 18.09
Date: Sat, 20 Oct 2018 21:57:43 +0000
Message-ID: <48749.c431621175@nixpkgs.nixlore.dev>
In-Reply-To: <48749@nixpkgs.nixlore.dev>
References: <48749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48749#issuecomment-431621175
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if related, but just an observation.

I notice the containers aren't running in `machine.slice`, but in `system.slice/system-container.slice` ...  
Usually, `systemd-nspawn` puts things in `machine.slice`, but for some reason, in NixOS it puts it in a different one. I also can't really trace back why this is the case... I wonder if it's related in any way?
