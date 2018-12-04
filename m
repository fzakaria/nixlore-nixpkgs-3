From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to package nvidia-docker tool for portable distribution
Date: Tue, 04 Dec 2018 22:48:38 +0000
Message-ID: <27999.c444289400@nixpkgs.nixlore.dev>
In-Reply-To: <27999@nixpkgs.nixlore.dev>
References: <27999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27999#issuecomment-444289400
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have some stuff lying around here: averelld/nixpkgs@5361ba7ea8a25b0716e27a4567517bded3a45723

Status: Unpolished, also doesn't work, because none of the nvidia/cuda libraries are found. But you can launch containers (maybe requires that you have ldconfig installed), the hook is properly called and it finds the hardware.

I think it would be better as a nixos module, because the nvidia libs will have to match the system versions, also that way it can use the system docker runc. ldconfig is pretty baked into the design of libnvidia-container, it manually parses those cache files, and makes them available to the container.

I think what might work is patching the ld.cache file location to e.g. `/run/nvidia/` or similar and having a startup-wrapping script (that is basically all that nvidia-docker is anyway) that generates a ldcache file with the stuff from `/run/opengl/lib` and whatever else might be needed, but I didn't try that yet.

If debug is enabled, you can see some helpful messages in `/var/log/nvidia-container-runtime-hook.log`

Edit: I like how libelf makes all of that bmake stuff redundant
