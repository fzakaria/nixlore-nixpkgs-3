From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] moosefs: init at 3.0.103
Date: Tue, 12 Mar 2019 14:52:46 +0000
Message-ID: <57136.rc264719791@nixpkgs.nixlore.dev>
In-Reply-To: <57136.patch.85caef02058b@nixpkgs.nixlore.dev>
References: <57136@nixpkgs.nixlore.dev> <57136.patch.85caef02058b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57136#discussion_r264719791
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/moosefs/default.nix b/pkgs/tools/filesystems/moosefs/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    sha256 = "0pqralv57ci4zwd75hz4pxmd4l9d4nib2mcsvrb6jndxqkaqcvns";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig makeWrapper ];
> +
> +  buildInputs =
> +    [ fuse libpcap zlib   
> +    ];

The formatting of these lines is kind of strange. How about this?

```nix
buildInputs = [ fuse libpacp zlib ];
```
