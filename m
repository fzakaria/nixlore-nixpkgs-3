From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 16.50 -> 16.60
Date: Wed, 08 Feb 2017 05:01:54 +0000
Message-ID: <22241.c278229898@nixpkgs.nixlore.dev>
In-Reply-To: <22241@nixpkgs.nixlore.dev>
References: <22241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22241#issuecomment-278229898
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ninegua You shouldn't need anything from amdgpu-pro to target OpenCL.  I would look at some of the apps in nixpkgs that use opencl to see how they get the headers/libs.

As for your xorg log, I've never seen `(EE) No devices detected.` before.  Do you have more than one gpu?

Also to double check, you have exactly `services.xserver.videoDrivers = [ "amdgpu-pro" ];`?

I have to call it a night, but you can always play with the open source drivers by using "amdgpu" instead of "amdgpu-pro".  They are pretty decent these days.
