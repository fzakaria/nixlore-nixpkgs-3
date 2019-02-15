From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Fri, 15 Feb 2019 18:58:23 +0000
Message-ID: <51733.c464160791@nixpkgs.nixlore.dev>
In-Reply-To: <51733@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#issuecomment-464160791
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realized that there are actually two problems left:
- This only works if hardware.opengl.driSupport32Bit is true
- The linuxPackages.nvidia_x11 bin reference and copying of it's binaries only works if the default kernel is in use, and not for example _latest.

How can I fix that? Especially accessing the actual kernelPackages from a package is probably not possible. So should I patch binaries in a module and put them in /run or something?
