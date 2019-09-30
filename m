From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ROS packaging
Date: Mon, 30 Sep 2019 05:54:15 +0000
Message-ID: <11713.c536412182@nixpkgs.nixlore.dev>
In-Reply-To: <11713@nixpkgs.nixlore.dev>
References: <11713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11713#issuecomment-536412182
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the prompt reply, @akru ! Thanks for sharing your ROS development approach - looks reasonable to me.

Have some more newbie questions if you don't mind:

1. It seems that pkgs in airalab is a fork from the official nixpkgs. What is the best way for me to try the ROS packages there without breaking my nixos setup which is currently based on the official nixpkgs? So far I have been developing `.nix` files in my own project directory, and run `nix-build` on them manually - does that sound wrong?

2. I tried copy your `catkin.nix` as shown in [this repo](https://github.com/breakds/nixros/blob/master/ros-modules/catkin.nix) with slight modification. Does this seem sane to you (I think I may be making newbie's mistake here). It seems to me that in this version of catkin the generated scripts from cmake (Catkin's CMakeLists.txt is generating installation scripts to install, by inspecting it), where some of the scripts has various assumptions of existed python packages or shebangs. I followed your example to patch them, but seemingly not enough. Is there any other typical patches that I could use to work this around?

Really appreciate your help!
