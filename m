From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfizz: init at unstable-2020-01-19
Date: Fri, 24 Jan 2020 03:46:33 +0000
Message-ID: <78039.rc370463599@nixpkgs.nixlore.dev>
In-Reply-To: <78039.patch.49085db022db@nixpkgs.nixlore.dev>
References: <78039@nixpkgs.nixlore.dev> <78039.patch.49085db022db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78039#discussion_r370463599
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sfizz/default.nix b/pkgs/applications/audio/sfizz/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "sfztools";
> +    repo = pname;
> +    rev = "864fe57c54513cf0cbbcf43ab9efd97d9f2b8976";
> +    sha256 = "0z74a1vag9iqqywkkvx3yg9l63as9f43lvjhal9xxmimn630mi3g";
> +    fetchSubmodules = true;
> +  };
> +
> +  buildInputs = [ cmake libjack2 libsndfile ];

sorry didn't see before
```suggestion
  nativeBuildInputs = [ cmake ];

  buildInputs = [ libjack2 libsndfile ];
```
