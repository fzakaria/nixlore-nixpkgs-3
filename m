From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Thu, 26 Jan 2017 08:26:10 +0000
Message-ID: <16654.rc97946776@nixpkgs.nixlore.dev>
In-Reply-To: <16654.patch.e92b8402b05f@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev> <16654.patch.e92b8402b05f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#discussion_r97946776
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/permissions-wrappers/permissions-wrapper.c b/nixos/modules/security/permissions-wrappers/permissions-wrapper.c
> @@ -0,0 +1,224 @@
> [...]
> +
> +int main(int argc, char * * argv)
> +{
> +    // I *think* it's safe to assume that a path from a symbolic link
> +    // should safely fit within the PATH_MAX system limit. Though I'm
> +    // not positive it's safe...
> +    char selfPath[PATH_MAX];
> +    int selfPathSize = readlink("/proc/self/exe", selfPath, sizeof(selfPath) - 1);

Why not allow readlink to use the entire buffer and assert that there is space left for the zero byte? I feel that the current code can hit a filesystem-specific path truncation security issue in a weird enough config.
