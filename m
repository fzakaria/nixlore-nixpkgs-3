From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: basalt-monado
Date: Wed, 30 Dec 2026 23:23:53 +0000
Message-ID: <607493.c8237891726@nixpkgs.nixlore.dev>
In-Reply-To: <607493@nixpkgs.nixlore.dev>
References: <607493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607493#issuecomment-8237891726
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked a bit more closely, the issue is that the lz4 package was updated on nixpkgs, specifically to lz4 1.11, which dropped the deprecated LZ4_compress_limitedOutput from its headers.

The reason the basalt package needs those is because it uses a ros_comm version from 2019.

So either we patch the package here with something like this:
```nix
# lz4 1.11 dropped the deprecated LZ4_compress_limitedOutput from its headers
postPatch = ''
  substituteInPlace thirdparty/ros/ros_comm/utilities/roslz4/src/lz4s.c --replace-fail LZ4_compress_limitedOutput LZ4_compress_default
'';
```

Or upstream updates their dependencies and therefor stops relying on the ancient submodule dependency.
