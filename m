From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crosvm: init at 77.0.3865.105
Date: Sun, 03 Nov 2019 09:55:20 +0000
Message-ID: <52352.rc341841468@nixpkgs.nixlore.dev>
In-Reply-To: <52352.patch.d3b0f178ef74@nixpkgs.nixlore.dev>
References: <52352@nixpkgs.nixlore.dev> <52352.patch.d3b0f178ef74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52352#discussion_r341841468
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/crosvm/default-seccomp-policy-dir.patch b/pkgs/applications/virtualization/crosvm/default-seccomp-policy-dir.patch
> @@ -0,0 +1,15 @@
> [...]
> ++++ b/src/main.rs
> +@@ -158,7 +158,9 @@ impl Default for Config {
> +             wayland_dmabuf: false,
> +             shared_dirs: Vec::new(),
> +             sandbox: !cfg!(feature = "default-no-sandbox"),
> +-            seccomp_policy_dir: PathBuf::from(SECCOMP_POLICY_DIR),
> ++            seccomp_policy_dir: PathBuf::from(
> ++                option_env!("DEFAULT_SECCOMP_POLICY_DIR").unwrap_or(SECCOMP_POLICY_DIR),

Should this be the other way round so it can still be customised on the command line?
