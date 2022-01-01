From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: qt + glx broken / segfault / "Could not initialize GLX"
Date: Sat, 01 Jan 2022 20:42:27 +0000
Message-ID: <85866.c1003614986@nixpkgs.nixlore.dev>
In-Reply-To: <85866@nixpkgs.nixlore.dev>
References: <85866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85866#issuecomment-1003614986
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this can be reproduced with glxinfo, which is not a Qt application, it seems like this probably has nothing to do with Qt.  Instead, these Qt errors are just how Qt fails when the display server doesn't support OpenGL.

The real question becomes: Why doesn't the display server support OpenGL?  Answer that and fix the config and these Qt programs will probably work.
