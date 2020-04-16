From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Build with VA-API but disable it by default
Date: Thu, 16 Apr 2020 04:15:45 +0000
Message-ID: <85253.c614405879@nixpkgs.nixlore.dev>
In-Reply-To: <85253@nixpkgs.nixlore.dev>
References: <85253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85253#issuecomment-614405879
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what to make of this.

On Aarch64 it does build and run, but the GPU thread crashes during startup and prints a [backtrace including VADisplayState::Initialize](https://gist.github.com/thefloweringash/13323384d9b7177ca3e9bc8d3a842636). Inspecting `chrome://gpu` shows the following warning:
> GPU process was unable to boot: GPU process crashed too many times with SwiftShader.
Disabled Features: all

Software webgl is no longer available. This happens even with the default chromium running with `--disable-accelerated-video-decode --disable-accelerated-video-encode`.

This could be a symptom of my particular graphics stack. I only have one graphical system to test this on at the moment and I'm using the panfrost driver which IIUC is still under active development.
