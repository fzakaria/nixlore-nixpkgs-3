From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPU hang with Intel graphics card and Chromium
Date: Tue, 09 Dec 2014 16:22:20 +0000
Message-ID: <5272.c66309592@nixpkgs.nixlore.dev>
In-Reply-To: <5272@nixpkgs.nixlore.dev>
References: <5272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5272#issuecomment-66309592
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What does chrome://gpu have to say about your gpu?

Also, try disabling bumblebee altogether.

Since NixOS is just compiling the plain Linux kernel without patches, the
proposed bug reporting process via freedesktop.org seems like the best
course of action.

On Tue Dec 09 2014 at 5:12:27 PM Ricardo M. Correia <
notifications@github.com> wrote:

> Hi,
>
> Ever since I updated my laptop to the latest release in the unstable
> channel (I hadn't updated in weeks) I'm having GPU hangs when using Google
> Chrome.
> The visible effect is that the screen appears to freeze for a while every
> now and then, and after about half an hour or so Google Chrome appears to
> freeze permanently.
>
> When this happens, the journal shows messages such as these:
>
> Dec 08 18:18:05 wizylap kernel: [drm] GPU crash dump saved to /sys/class/drm/card0/error
> Dec 08 18:18:05 wizylap kernel: [drm] GPU hangs can indicate a bug anywhere in the entire gfx stack, including userspace.
> Dec 08 18:18:05 wizylap kernel: [drm] Please file a _new_ bug report on bugs.freedesktop.org against DRI -> DRM/Intel
> Dec 08 18:18:05 wizylap kernel: [drm] drm/i915 developers can then reassign to the right component if it's not a kernel issue.
> Dec 08 18:18:05 wizylap kernel: [drm] The gpu crash dump is required to analyze gpu hangs, so please always attach it.
> Dec 08 18:18:14 wizylap display-manager-start[2028]: (EE) [mi] EQ overflowing.  Additional events will be discarded until existing events are processed.
> Dec 08 18:18:14 wizylap display-manager-start[2028]: (EE)
> Dec 08 18:18:14 wizylap display-manager-start[2028]: (EE) Backtrace:
> Dec 08 18:18:14 wizylap display-manager-start[2028]: (EE)
> Dec 08 18:18:14 wizylap display-manager-start[2028]: (EE) [mi] These backtraces from mieqEnqueue may point to a culprit higher up the stack.
> Dec 08 18:18:14 wizylap display-manager-start[2028]: (EE) [mi] mieq is _NOT_ the cause.  It is a victim.
> Dec 08 18:18:15 wizylap kernel: [drm:ring_stuck] _ERROR_ Kicking stuck wait on render ring
> Dec 08 18:18:15 wizylap display-manager-start[2028]: [mi] Increasing EQ size to 1024 to prevent dropped events.
> Dec 08 18:18:15 wizylap display-manager-start[2028]: [mi] EQ processing has resumed after 11 dropped events.
> Dec 08 18:18:15 wizylap display-manager-start[2028]: [mi] This may be caused my a misbehaving driver monopolizing the server's resources.
> Dec 08 18:18:44 wizylap kernel: [drm:ring_stuck] _ERROR_ Kicking stuck wait on render ring
>
> I've also tried upgrading to the 3.17.6 kernel instead of 3.14.25 but the
> errors remain, although with slightly different messages:
>
> Dec 08 19:29:11 wizylap kernel: [drm] GPU HANG: ecode -1:0x00000000, reason: Kicking stuck wait on render ring, action: continue
> Dec 08 19:29:11 wizylap kernel: [drm] GPU hangs can indicate a bug anywhere in the entire gfx stack, including userspace.
> Dec 08 19:29:11 wizylap kernel: [drm] Please file a _new_ bug report on bugs.freedesktop.org against DRI -> DRM/Intel
> Dec 08 19:29:11 wizylap kernel: [drm] drm/i915 developers can then reassign to the right component if it's not a kernel issue.
> Dec 08 19:29:11 wizylap kernel: [drm] The gpu crash dump is required to analyze gpu hangs, so please always attach it.
> Dec 08 19:29:11 wizylap kernel: [drm] GPU crash dump saved to /sys/class/drm/card0/error
> Dec 08 19:29:21 wizylap kernel: [drm] GPU HANG: ecode -1:0x00000000, reason: Kicking stuck wait on render ring, action: continue
> Dec 08 19:42:46 wizylap kernel: [drm] GPU HANG: ecode -1:0x00000000, reason: Kicking stuck wait on render ring, action: continue
> Dec 08 19:42:54 wizylap kernel: [drm] GPU HANG: ecode -1:0x00000000, reason: Kicking stuck wait on render ring, action: continue
> Dec 08 19:44:16 wizylap kernel: [drm] GPU HANG: ecode -1:0x00000000, reason: Kicking stuck wait on render ring, action: continue
> Dec 08 19:44:30 wizylap display-manager-start[2056]: (EE) [mi] EQ overflowing.  Additional events will be discarded until existing events are processed.
> Dec 08 19:44:30 wizylap display-manager-start[2056]: (EE)                                                                                                                                                        Dec 08 19:44:30 wizylap display-manager-start[2056]: (EE) Backtrace:                                                                                                                                              Dec 08 19:44:30 wizylap display-manager-start[2056]: (EE)                                                                                                                                                        Dec 08 19:44:30 wizylap display-manager-start[2056]: (EE) [mi] These backtraces from mieqEnqueue may point to a culprit higher up the stack.
> Dec 08 19:44:30 wizylap display-manager-start[2056]: (EE) [mi] mieq is _NOT_ the cause.  It is a victim.
> Dec 08 19:44:31 wizylap kernel: [drm] GPU HANG: ecode -1:0x00000000, reason: Kicking stuck wait on render ring, action: continue
> Dec 08 19:44:31 wizylap display-manager-start[2056]: [mi] Increasing EQ size to 1024 to prevent dropped events.
> Dec 08 19:44:31 wizylap display-manager-start[2056]: [mi] EQ processing has resumed after 61 dropped events.
> Dec 08 19:44:31 wizylap display-manager-start[2056]: [mi] This may be caused my a misbehaving driver monopolizing the server's resources.
> Dec 08 19:45:05 wizylap kernel: [drm] GPU HANG: ecode -1:0x00000000, reason: Kicking stuck wait on render ring, action: continue
> Dec 08 19:45:05 wizylap kernel: [drm] no progress on render ring
> Dec 08 19:45:05 wizylap kernel: [drm] GPU HANG: ecode -1:0x00000000, reason: Ring hung, action: reset
>
> For reference:
> - I'm using the Intel i915 kernel driver.
> - X reports my graphics card as being "Intel(R) HD Graphics 3000".
> - I'm using the bumblebee NixOS service, but I'm not running any
>   application with optirun or primusrun/
> - If I use Firefox instead of Google Chrome, the errors seem to
>   disappear. Although, I haven't tried any 3D games or anything similar.
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/5272.
