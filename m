From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: QTEE minkipc stack
Date: Mon, 14 Dec 2026 21:03:22 +0000
Message-ID: <602453.rc4920185059@nixpkgs.nixlore.dev>
In-Reply-To: <602453.patch.b0fd5fbe517f@nixpkgs.nixlore.dev>
References: <602453@nixpkgs.nixlore.dev> <602453.patch.b0fd5fbe517f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602453#discussion_r4920185059
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214210322.Yp55Bmz3-ch2-0gUppxEkeXZFwKy9b_WgA_WocWWjmI@z>

> diff --git a/pkgs/by-name/qc/qcomtee/package.nix b/pkgs/by-name/qc/qcomtee/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "BUILD_UNITTEST" true)
> +    (lib.cmakeFeature "QCBOR_DIR_HINT" "${qcbor}")
> +  ];
> +
> +  postInstall = ''
> +    install -Dm755 tests/qcomteetest "$out/bin/qcomteetest"

Idk should we carry this test package? At least it helped me to ensure QTEE works
