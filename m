From: "donbright" <donbright@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Mon, 11 Dec 2017 22:10:13 +0000
Message-ID: <9415.c350874912@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-350874912
X-GitHub-Login: donbright
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

inspired by all the above..... i was  experimenting with a kludge for OpenSCAD  that uses some.. uhm.. .unusual facts about dynamic linkers and directory searching of dlopen() on linux and patchelf. I have tested about a dozen different linux distros on several different x86 machines, including amd hardware, nvidia hardware, intel 915 and 965 hardware, with open source drivers, and nvidia's closed source driver. and the software driver.

https://github.com/openscad/openscad/tree/nixbuild

The basic theory is that you isolate the various dependency library .so files into multiple subdirectories, and mess around with the RPATHs and other unusual features of ELF on linux. In this way you can manipulate not only your main program into loading a specific libGL.so, but you can also manipulate libGL.so into loading specific driver .so files, and also manipulate those driver .so files into loading specific versions of libraries that they need. So you can have two different versions of  **libwhatever.so**, in the overall dependency tree of your main program, and it turns out to be OK. 

The duplicate .so files aren't technically linked "directly" into your program... they are loaded individually by the shared object loader at runtime - combining this fact with the hierarchically isolated way that ELF dynamic object files, including libGL.so, load and calls its dependencies at runtime, and our RPATH manipulation, it means that you can have **somefunction()** inside **libwhatever.so** that is from Nvidia's _proprietary_ bundle of files, then also have **somefunction()** inside **libwhatever.so** from the _system_ and they wont crash or smash each other. This also works with stuff like QT which dynamically loads libGL.so. 

The basic theory is here in a tiny program that i used to test this hypothesis:

https://github.com/donbright/mrpblt

I am like 90% sure this is correct? It seemed to work with OpenSCAD ok on, as i said, about a dozen  different linux versions, on four machines, and I was deep into testing but it kind of overwhelmed me, the complexity of figuring out the simplest way to organize the build process to where it would work both with Nvidia proprietary drivers and open source drivers. It winds up copying a huge tree of .so files into a subdirectory of the build, inspired by how  the `__qt5_nix__` subdirectory magically comes into existence for qmake qt5 programs under nix shell. It also requires modifying the generated binary be modified so it only looks under those subdirs for certain things. 

Also reading about why Nvidia has proprietary drivers, and how the PC graphics card industry works, was kind of depressing. The amount of time any graphics project spends working around OpenGL issues might be better spent preparing for Vulkan future: https://www.gamedev.net/forums/topic/666419-what-are-your-opinions-on-dx12vulkanmantle/?tab=comments#comment-5215019
