From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kde-gtk-config: GLib-GIO-ERROR **: No GSettings schemas are installed on the system
Date: Sat, 12 May 2018 23:23:58 +0000
Message-ID: <38919.c388590078@nixpkgs.nixlore.dev>
In-Reply-To: <38919@nixpkgs.nixlore.dev>
References: <38919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38919#issuecomment-388590078
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar It would have to do something different with the schemas so that the wrappers are not required. The problem is that the wrapper goes only around an executable, but `kde-gtk-config` provides a plugin (shared library) that cannot be wrapped.

Something else I might be able to do is patch the provided plugin to modify the environment, if I can get the correct environment settings during the build.
