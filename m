From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftshader: init at 2020-03-31
Date: Wed, 08 Apr 2020 06:58:33 +0000
Message-ID: <83874.c610786591@nixpkgs.nixlore.dev>
In-Reply-To: <83874@nixpkgs.nixlore.dev>
References: <83874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83874#issuecomment-610786591
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ralith This looks like a problem in (at least) `vulkaninfo`. running under gdb without the code that aborts when under a debugger (in `log_trap`) shows the crash takes place in `vulkaninfo`:
```
Thread 1 "vulkaninfo" received signal SIGSEGV, Segmentation fault.
0x000000000042d71f in chain_iterator_surface_capabilities2(Printer&, AppInstance&, AppGpu&, void*, VulkanVersion) ()
(gdb) bt
#0  0x000000000042d71f in chain_iterator_surface_capabilities2(Printer&, AppInstance&, AppGpu&, void*, VulkanVersion) ()
#1  0x0000000000433b38 in DumpSurfaceCapabilities(Printer&, AppInstance&, AppGpu&, AppSurface&) ()
#2  0x000000000043b723 in DumpSurface(Printer&, AppInstance&, AppGpu&, AppSurface&, std::set<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::less<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::allocator<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > > >) ()
#3  0x000000000043f3c1 in DumpPresentableSurfaces(Printer&, AppInstance&, std::vector<std::unique_ptr<AppGpu, std::default_delete<AppGpu> >, std::allocator<std::unique_ptr<AppGpu, std::default_delete<AppGpu> > > > const&, std::vector<std::unique_ptr<AppSurface, std::default_delete<AppSurface> >, std::allocator<std::unique_ptr<AppSurface, std::default_delete<AppSurface> > > > const&) ()
#4  0x000000000040f899 in main ()
```
@c0d1f1ed Do you agree? would it be best to open an issue against swiftshader or vulkan-tools?
