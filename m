From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wesnoth: 1.14.1 -> 1.14.2
Date: Tue, 29 May 2018 19:31:44 +0000
Message-ID: <41220.c392913226@nixpkgs.nixlore.dev>
In-Reply-To: <41220@nixpkgs.nixlore.dev>
References: <41220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41220#issuecomment-392913226
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41220&attempt_id=b7381b26-e817-4cb6-917e-58076d077ee6)

Attempted: wesnoth

Partial log (click to expand)
```
[ 98%] Building CXX object src/CMakeFiles/wesnoth-client.dir/whiteboard/side_actions.cpp.o
[ 98%] Building CXX object src/CMakeFiles/wesnoth-client.dir/whiteboard/action.cpp.o
[ 98%] Building CXX object src/CMakeFiles/wesnoth-client.dir/whiteboard/suppose_dead.cpp.o
/build/wesnoth-1.14.2/src/savegame.cpp: In static member function 'static bool savegame::savegame::is_illegal_file_char(char)':
/build/wesnoth-1.14.2/src/savegame.cpp:418:49: warning: comparison is always true due to limited range of data type [-Wtype-limits]
  return c == '/' || c == '\\' || c == ':' || (c >= 0x00 && c < 0x20)
                                               ~~^~~~~~~
[ 98%] Building CXX object src/CMakeFiles/wesnoth-client.dir/whiteboard/utility.cpp.o
building of '/nix/store/n5sp2p60sj0xsyivpwvgsznja4v7la3s-wesnoth-1.14.2.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/n5sp2p60sj0xsyivpwvgsznja4v7la3s-wesnoth-1.14.2.drv' failed
```
