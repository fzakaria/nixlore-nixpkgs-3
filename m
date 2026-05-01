From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teensyduino: "processing/app/Base.class" wrong size, unsupported Arduino version. Does not match Arduino 1.8.2
Date: Fri, 01 May 2026 01:15:17 +0000
Message-ID: <33147.c4357239380@nixpkgs.nixlore.dev>
In-Reply-To: <33147@nixpkgs.nixlore.dev>
References: <33147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33147#issuecomment-4357239380
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears resolved by a workaround in `pkgs/development/embedded/arduino/arduino-core/default.nix`. Before running the Teensyduino installer, the build swaps the locally-built `arduino-core.jar` / `pde.jar` for the official upstream prebuilt jars (`arduino_dist_src`), runs the installer (which then passes its size check), then restores the locally-built jars. See the comment "Used because teensyduino requires jars be a specific size" and the install logic guarded by `withTeensyduino`.

Closing as worked around — please reopen if it resurfaces.
