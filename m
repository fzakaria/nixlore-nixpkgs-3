From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waylandpp: 0.2.5 -> 0.2.6
Date: Thu, 10 Oct 2019 19:49:28 +0000
Message-ID: <70811.c540755048@nixpkgs.nixlore.dev>
In-Reply-To: <70811@nixpkgs.nixlore.dev>
References: <70811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70811#issuecomment-540755048
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, kodiPlainWayland doesn't build for me:

  Error log
```
In file included from /nix/store/bnkpc9rgn4l79s0k1gska6an99qf1v41-waylandpp-0.2.6/include/wayland-client.hpp:38,
                 from /build/source/xbmc/windowing/wayland/Connection.h:13,
                 from /build/source/xbmc/windowing/wayland/ShellSurfaceXdgShell.h:11,
                 from /build/source/xbmc/windowing/wayland/ShellSurfaceXdgShell.cpp:9:
/nix/store/bnkpc9rgn4l79s0k1gska6an99qf1v41-waylandpp-0.2.6/include/wayland-util.hpp: In instantiation of 'wayland::array_t::operator std::vector<T>() const [with T = wayland::xdg_toplevel_state]':
/nix/store/pcs8pq4a5rkym1hzibqz7da45fxkmig7-gcc-8.3.0/include/c++/8.3.0/bits/std_function.h:297:37:   required from 'static void std::_Function_handler<void(_ArgTypes ...), _Functor>::_M_invoke(const std::_Any_data&, _ArgTypes&& ...) [with _Functor = KODI::WINDOWING::WAYLAND::CShellSurfaceXdgShell::CShellSurfaceXdgShell(KODI::WINDOWING::WAYLAND::IShellSurfaceHandler&, wayland::display_t&, const wayland::xdg_wm_base_t&, const wayland::surface_t&, const string&, const string&)::<lambda(int32_t, int32_t, std::vector<wayland::xdg_toplevel_state>)>; _ArgTypes = {int, int, wayland::array_t}]'
/nix/store/pcs8pq4a5rkym1hzibqz7da45fxkmig7-gcc-8.3.0/include/c++/8.3.0/bits/std_function.h:675:19:   required from 'std::function<_Res(_ArgTypes ...)>::function(_Functor) [with _Functor = KODI::WINDOWING::WAYLAND::CShellSurfaceXdgShell::CShellSurfaceXdgShell(KODI::WINDOWING::WAYLAND::IShellSurfaceHandler&, wayland::display_t&, const wayland::xdg_wm_base_t&, const wayland::surface_t&, const string&, const string&)::<lambda(int32_t, int32_t, std::vector<wayland::xdg_toplevel_state>)>; <template-parameter-2-2> = void; <template-parameter-2-3> = void; _Res = void; _ArgTypes = {int, int, wayland::array_t}]'
/nix/store/pcs8pq4a5rkym1hzibqz7da45fxkmig7-gcc-8.3.0/include/c++/8.3.0/bits/std_function.h:524:4:   required from 'std::function<_Res(_ArgTypes ...)>::_Requires<std::function<_Res(_ArgTypes ...)>::_Callable<typename std::decay<_U1>::type>, std::function<_Res(_ArgTypes ...)>&> std::function<_Res(_ArgTypes ...)>::operator=(_Functor&&) [with _Functor = KODI::WINDOWING::WAYLAND::CShellSurfaceXdgShell::CShellSurfaceXdgShell(KODI::WINDOWING::WAYLAND::IShellSurfaceHandler&, wayland::display_t&, const wayland::xdg_wm_base_t&, const wayland::surface_t&, const string&, const string&)::<lambda(int32_t, int32_t, std::vector<wayland::xdg_toplevel_state>)>; _Res = void; _ArgTypes = {int, int, wayland::array_t}; std::function<_Res(_ArgTypes ...)>::_Requires<std::function<_Res(_ArgTypes ...)>::_Callable<typename std::decay<_U1>::type>, std::function<_Res(_ArgTypes ...)>&> = std::function<void(int, int, wayland::array_t)>&]'
/build/source/xbmc/windowing/wayland/ShellSurfaceXdgShell.cpp:78:3:   required from here
/nix/store/bnkpc9rgn4l79s0k1gska6an99qf1v41-waylandpp-0.2.6/include/wayland-util.hpp:472:7: error: invalid static_cast from type 'wayland::xdg_toplevel_state*' to type 'const char*'
       wl_array_for_each_cpp(p, &a)
       ^~~~~~~~~~~~~~~~~~~~~
make[2]: *** [build/windowing/wayland/CMakeFiles/windowing_WAYLAND.dir/build.make:193: build/windowing/wayland/CMakeFiles/windowing_WAYLAND.dir/ShellSurfaceXdgShell.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:10294: build/windowing/wayland/CMakeFiles/windowing_WAYLAND.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
```
I'm on `x86_64-linux` and built it using `nix-review` so I don't know how the bot managed to build it (or maybe he didn't and I misunderstood its message). I'll look into it in more details later, and maybe contact Kodi upstream. (Or wayland++, since it seems like a breaking change in a minor release)
