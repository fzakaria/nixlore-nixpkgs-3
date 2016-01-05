From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to open fglrx_dri.so
Date: Tue, 05 Jan 2016 19:18:57 +0000
Message-ID: <11740.c169102339@nixpkgs.nixlore.dev>
In-Reply-To: <11740@nixpkgs.nixlore.dev>
References: <11740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11740#issuecomment-169102339
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libglx.so is part of the opengl implementation. The open source implementation named mesa is not feature complete. That is to say that it does not fully support all current opengl standards. It is on going work and is progressing.
AMD cards support opengl extensions which are proprietary which are not part of the current opengl standards so AMD bundle libglx.so with their driver which supports their own proprietary opengl extensions (which are not part of the opengl specification) and may (or may not) include feature completeness for existing opengl standards which are not complete in mesa.
So it is better for catalyst to not use libglx.so provided by mesa if you want to use AMD supported opengl feature x or proprietary extension x which is provided by the opengl library AMD have bundled with their driver.

This relates to glxinfo because glxinfo is a tool to look at opengl information supported by a driver. Depending upon whether the driver uses libglx.so from AMD or not will depend upon what is returned by the program. switchlibglx is supposed to enable a user to switch between the driver using mesa opengl or the AMD bundled opengl. In it's current form it will not work in nixos.

glxinfo not working does not effect direct rendering. glxinfo only reports that direct rendering is not enabled because it cannot probe to find out.
clinfo from the AMD sdk is actually how you check the AMD catalyst driver. I haven't tried it although it has been packaged.

nixpkgs/pkgs/tools/graphics/glxinfo/ needs to be patched using patchelf or compiled so that the paths to the libraries are correct should ati-drivers be installed (and I suspect also the non free nvidia drivers also) in order that it works should a non-free driver be installed.
