From: "damienleone" <damienleone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken vulkan surface type VK_KHR_xcb_surface with nvidia_x11 version 390.48
Date: Wed, 13 Jun 2018 00:10:13 +0000
Message-ID: <39149.c396773057@nixpkgs.nixlore.dev>
In-Reply-To: <39149@nixpkgs.nixlore.dev>
References: <39149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39149#issuecomment-396773057
X-GitHub-Login: damienleone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Rotaerk Your post on our forums brought me here.  I had not noticed this bug report before.

I took a look and found that the issue was due to our Vulkan ICD not being able to dlopen() libxcb-glx.so.0 when initializing the XCB path.  We first dlopen() libxcb.so.1, which succeeds, then we fail to dlopen() libxcb-glx.so.0.

I am not very familiar with NixOS but from what I can tell both libxcb.so.1 and libxcb-glx.so.0 are available in the same directory (./nix/store/sjr3r24v00n4lk6aamnfgp868kj75n06-libxcb-1.12/lib)
