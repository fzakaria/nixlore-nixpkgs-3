From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QGtkStyle and unstyled Qt 5 applications
Date: Thu, 02 Jun 2016 13:27:46 +0000
Message-ID: <15926.c223290925@nixpkgs.nixlore.dev>
In-Reply-To: <15926@nixpkgs.nixlore.dev>
References: <15926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15926#issuecomment-223290925
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And, uh-oh, adding the plugin into environment actually fixes calls from libQtWidgets. I'm not sure I can imagine how that works on their side.

When you `dlopen()` a shared object (like the plugin), `ld` adds its `RPATH` to your own. So, `libQtWidgets` loads the plugin and when it subsequently tries to `dlopen()` `libgtk-x11`, `ld` looks in the combined `RPATH` of everything loaded by the current process (including the plugin). There is no reason for you to know any of this, but that's how the linker works! :smiley: 

> Also, do I understand correctly that now when we split GTK style plugin into another output we can drop gtkStyle flag (I'm not even sure it would work disabled because moving the plugin to another output is unconditional)? If it's okay I'll prepare a patch.

Yes, that would be fine. I thought I removed it already, but I must have forgotten.
