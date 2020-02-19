From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-containers: fix atomic restart
Date: Wed, 19 Feb 2020 13:02:30 +0000
Message-ID: <80169.c588216934@nixpkgs.nixlore.dev>
In-Reply-To: <80169@nixpkgs.nixlore.dev>
References: <80169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80169#issuecomment-588216934
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'll have to keep `KillMode=mixed` by the way. it's also used upstream. I asked for the reason and this was the answer:

> michich, when the kernel wants to stop properly the system (for instance, because you pressed the power button) it sends 
SIGTERM to init, wait for some time, then powers down                                                                    
to emulate that for a container, you send SIGTERM to the main process (the init of the container)                        
then you wait a bit                                                                                                      
then you SIGKILL everything, which is the equivalent for a container of shutting down
