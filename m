From: "ppaalanen" <ppaalanen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Solve the libGL ABI problem
Date: Thu, 18 Nov 2021 11:44:46 +0000
Message-ID: <31189.c972790681@nixpkgs.nixlore.dev>
In-Reply-To: <31189@nixpkgs.nixlore.dev>
References: <31189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31189#issuecomment-972790681
X-GitHub-Login: ppaalanen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would not expect the libcapsule approach work with libwayland-client. While libwayland-client is developed in a backward compatible way to not break the ABI, I do not think it ever considered having multiple different versions of itself to be interoperable.

What I mean is, an application calls libwayland-client to create a `wl_display` and passes that through EGL API to the EGL implementation. The EGL implementation is better use the exact same version of libwayland-client so that the internal details of the opaque `wl_display` object and others are the same.

Now, EGL implementation is different from the GL implementations and drivers but close enough that I thought of mentioning it.

With X11 you have the workaround that the EGL or whatever implementation could just open more X11 connections itself and just pass the window id around, but that won't work with Wayland where you must use the same connection where all the protocol objects live, and your windows simply do not exist on additional connections.
