From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easystroke: init at unstable-2016-07-05
Date: Mon, 17 Dec 2018 18:38:10 +0000
Message-ID: <52424.rc242266779@nixpkgs.nixlore.dev>
In-Reply-To: <52424.patch.14bf75f38a11@nixpkgs.nixlore.dev>
References: <52424@nixpkgs.nixlore.dev> <52424.patch.14bf75f38a11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52424#discussion_r242266779
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/easystroke/default.nix b/pkgs/applications/misc/easystroke/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    (fetchpatch {
> +      # Switch from fork to g_spawn_async; fixes zombie process bug
> +      url = "https://github.com/thjaeger/easystroke/commit/0e60f1630fc6267fcaf287afef3f8c5eaafd3dd9.patch";
> +      sha256 = "0jsj6nrkv69ncz9lyjw9pvc2pyk3zp7gjflmvmb6pkq8dxqhj3lg";
> +    })
> +    (fetchpatch {
> +      # Add tray icon option to toggle easystroke on/off
> +      url = "https://aur.archlinux.org/cgit/aur.git/plain/add-toggle-option.patch?h=easystroke-git";

You ought to pin this to a specific commit revision, in order to prevent breakage:

https://aur.archlinux.org/cgit/aur.git/plain/add-toggle-option.patch?h=easystroke-git&id=fcd9c1080cddbabae3e85a2f6d8c8be5c2b7c13d
