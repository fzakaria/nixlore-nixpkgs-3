From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-settings could not find the registry key file
Date: Sun, 21 Aug 2016 20:57:22 +0000
Message-ID: <17810.c241281618@nixpkgs.nixlore.dev>
In-Reply-To: <17810@nixpkgs.nixlore.dev>
References: <17810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17810#issuecomment-241281618
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are having problems with graphics drivers please include the intel cpu model and nvidia gpu model otherwise opening an issue is pointless and cannot be looked into.

The path is hardcoded for nvidia-application-profiles-key-documentation
https://github.com/NVIDIA/nvidia-settings/blob/488accd5dc9b2f2392a4eb047807228d985cdd44/src/gtk%2B-2.x/ctkappprofile.c#L3669L3675

nvidia-settings is distributed as a binary with the driver so you would have to build it from source and I am unsure if versions are backwards compatible.  It is only a warning that the file wasn't found and it is unlikely that anyone is using the application-profiles functionality associated with this.
http://www.nvidia.com/object/profiles.html
