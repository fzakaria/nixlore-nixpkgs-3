From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freenect: 0.5.5 -> 0.5.7, Enable Darwin
Date: Mon, 19 Mar 2018 21:53:15 +0000
Message-ID: <37033.c374393899@nixpkgs.nixlore.dev>
In-Reply-To: <37033@nixpkgs.nixlore.dev>
References: <37033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37033#issuecomment-374393899
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: there are sporadic segfaults when detecting kinect devices, but running the program (e.g. `freenect-cppview`) multiple times eventually works. I think this is due to this package using system CoreFoundation while libusb uses a nix-provided one. I'll submit a patch this weekend.
