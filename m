From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] SELinux libs and tools: 2.4 -> 2.7
Date: Wed, 28 Mar 2018 16:36:18 +0000
Message-ID: <36978.c376952160@nixpkgs.nixlore.dev>
In-Reply-To: <36978@nixpkgs.nixlore.dev>
References: <36978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36978#issuecomment-376952160
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil why does it matter? That placeholder is in a new package so this shouldn't break anything nix 1.11 users had before, or does it?

On March 28, 2018 5:55:53 PM GMT+02:00, Silvan Mosberger <notifications@github.com> wrote:
>Infinisil commented on this pull request.
>
>
>
>> +
>+  src = fetchurl {
>+    url =
>"https://raw.githubusercontent.com/wiki/SELinuxProject/selinux/files/releases/${se_release}/selinux-sandbox-${version}.tar.gz";
>+    sha256 = "0hf5chm90iapb42njaps6p5460ys3ajh5446ja544vdbh01n544l";
>+  };
>+
>+  nativeBuildInputs = [ wrapPython ];
>+  buildInputs = [ bash coreutils libcap_ng policycoreutils python3
>xorgserver openbox xmodmap dbus ];
>+  propagatedBuildInputs = [ pygobject3 selinux-python ];
>+
>+  postPatch = ''
>+    # Fix setuid install
>+    substituteInPlace Makefile --replace "-m 4755" "-m 755"
>+    substituteInPlace sandboxX.sh \
>+      --replace "#!/bin/sh" "#!${bash}/bin/sh" \
>+      --replace "/usr/share/sandbox/start" "${placeholder
>"out"}/share/sandbox/start" \
>
>This doesn't work for Nix 1.11 users, please correct this as seen in
>https://github.com/NixOS/nixpkgs/pull/37860
>
>--
>You are receiving this because you were mentioned.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/36978#pullrequestreview-107740602
