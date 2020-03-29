From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] WIP: xrdesktop packages & gnome-shell xrdesktop
Date: Sun, 29 Mar 2020 17:22:05 +0000
Message-ID: <83527.c605669961@nixpkgs.nixlore.dev>
In-Reply-To: <83527@nixpkgs.nixlore.dev>
References: <83527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83527#issuecomment-605669961
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have an overlay here for these packages:
https://github.com/danielfullmer/xrdesktop-overlay

My understanding is that the authors are working to upstream their gnome changes. The version for KDE does not require any invasive patching, and could (in principle) be included in nixpkgs. However, I have not been able to get KDE to work yet with their latest version of xrdesktop.

@mkg20001  I noticed your `gxr` doesn't include `openvr` as a dependency? I think for it to be useful, you'd need to include at least one of the two backends, `openvr` or `openxr`, as dependencies. The `openxr` support for `gxr` is new, and I haven't yet added `openxr`/`monado` to my overlay.
