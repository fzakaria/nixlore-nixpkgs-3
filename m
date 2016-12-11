From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nghttp2: 1.16.1 -> 1.17.0
Date: Sun, 11 Dec 2016 16:14:40 +0000
Message-ID: <21029.c266290756@nixpkgs.nixlore.dev>
In-Reply-To: <21029@nixpkgs.nixlore.dev>
References: <21029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21029#issuecomment-266290756
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

Looking back at the nghttp2 Nix definition : the postPatch action is not needed anymore since it has been patched upstream a long time ago. See :
- https://github.com/nghttp2/nghttp2/commit/e2c0a3e43b294715aad29528d975472071face40
- https://github.com/nghttp2/nghttp2/blob/v1.17.0/configure.ac#L420

I also noticed that the optional dependencies [ jansson boost libxml2 jemalloc ] will never be used even if passed as arguments. They are not added to the build inputs if not null.

@vcunat you can judge if the correction (and another mass-rebuild) is worthwhile at this point.
