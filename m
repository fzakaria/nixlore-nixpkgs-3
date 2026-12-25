From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi: gpu process crashing on startup with amdgpu
Date: Fri, 25 Dec 2026 17:40:10 +0000
Message-ID: <605771.c8072516988@nixpkgs.nixlore.dev>
In-Reply-To: <605771@nixpkgs.nixlore.dev>
References: <605771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605771#issuecomment-8072516988
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Surprises everywhere! 😆 

I'd say it's less of a package issue and more related to your environment. As you said, launching via terminal is fine, launching via kde/krunner breaks. 

Let's try this: On `vivaldi://about` on the left box, under the show more link, are executable path and command line. I'd compare these with the values from vivaldi started via terminal. And starting vivaldi via terminal with the command line options from the kde run. 

And while you're on it:

```
systemctl --user show-environment | sort > ~/env-kde.txt
env | sort > ~/env-term.txt
diff ~/env-kde.txt ~/env-term.txt
```

Suspects in the diff: LIBVA_DRIVER_NAME, __EGL_VENDOR_LIBRARY_FILENAMES, LD_LIBRARY_PATH, XDG_DATA_DIRS, WAYLAND_DISPLAY / XDG_SESSION_TYPE, /run/opengl-driver.

And merry christmas!
