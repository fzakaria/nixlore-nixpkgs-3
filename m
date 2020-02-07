From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Fri, 07 Feb 2020 13:50:10 +0000
Message-ID: <79370.c583396840@nixpkgs.nixlore.dev>
In-Reply-To: <79370@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#issuecomment-583396840
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can test on rPi with https://gist.github.com/sorki/c72dfbf1af51f7a42693622fbd020f07

I think that the previous `hardware.deviceTree.base` package was used mainly with `deviceTree_rpi` (which should probably be removed as well as in #67989). Provided you don't need to apply overlays you can still set `hardware.deviceTree.kernelPackage` to custom derivation. I guess that not many people are using their custom `dtbs` instead of one provided by kernel + overlays as that would require a lot of maintenance.
