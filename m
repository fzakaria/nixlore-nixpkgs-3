From: "mixmixmix" <mixmixmix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't nuke all build information in opencv, consistency
Date: Mon, 22 Mar 2021 18:59:37 +0000
Message-ID: <83595.c804315130@nixpkgs.nixlore.dev>
In-Reply-To: <83595@nixpkgs.nixlore.dev>
References: <83595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83595#issuecomment-804315130
X-GitHub-Login: mixmixmix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was surprised to stumble upon it. If there is a reason to remove this build information we should at least provide an explanation how to find it.
For me I needed to find out where the symlink in python library cv2 (`cv2.__file__`) points to and then check the build log for it
 `nix log /nix/store/ibak5b5650j4i18cq49fivsl9m4pbd6h-opencv-4.3.0`
