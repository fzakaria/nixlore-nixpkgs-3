From: "spencerjanssen" <spencerjanssen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nvidia-x11: add a symlink for libGLESv2.so.2
Date: Tue, 28 Jul 2015 08:17:49 +0000
Message-ID: <9024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9024
X-GitHub-Login: spencerjanssen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nvidia's EGL stack looks for libGLESv2.so.2 at runtime (confirmed by
watching strace), however builder.sh only provides a libGLESv2.so.1
symlink.

On my system (and I suspect others) the nvidia EGL stack does not work.  You can test it by running weston in an X11 session -- it will probably fail with a message that it couldn't create an EGL context.  I had a look at the strace output and found attempts to locate libGLESv2.so.2.  On a hunch I hacked up the installer to leave a symlink from libGLESv2.so.2 to libGLESv2.so.XXX, which has fixed the problem with weston at least.

I'm not exactly confident that this is the correct fix so this patch probably needs further review.  Feel free to ping me (sjanssen) on IRC if you'd like.

I also confirmed that the patch builds against latest master.

cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9024
base-commit: fba4a950685023bc792422665b2dbe9934ebc9c6
