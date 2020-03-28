From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linphone: 3.12.0 -> unstable-2020-03-06
Date: Sat, 28 Mar 2020 10:19:47 +0000
Message-ID: <82939.c605425727@nixpkgs.nixlore.dev>
In-Reply-To: <82939@nixpkgs.nixlore.dev>
References: <82939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82939#issuecomment-605425727
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downloading the Cisco file (`libopenh264.so`) didn't work probably because it tries to install it under nix store. Now, if someone wants to remove the H264 plugin for Linphone, one needs to remove the wrapping done in install phase of linphone. Another option could be that `mediastreamer-openh264` input is set to something dummy. Is this something we need to support? Does someone need to disable `openh264` or `mediastreamer-openh264` packages in nixpkgs while using Linphone?
