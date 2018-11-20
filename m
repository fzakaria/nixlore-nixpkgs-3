From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvisor: init at 2018-11-10
Date: Tue, 20 Nov 2018 01:15:54 +0000
Message-ID: <50218.rc234840101@nixpkgs.nixlore.dev>
In-Reply-To: <50218.rc234571015@nixpkgs.nixlore.dev>
References: <50218@nixpkgs.nixlore.dev> <50218.rc234571015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50218#discussion_r234840101
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/gvisor/default.nix b/pkgs/applications/virtualization/gvisor/default.nix
> @@ -0,0 +1,176 @@
> [...]
> +
> +      # Find git repositories and remove the `.git` directory entirely; Bazel
> +      # appears to work just fine, and this is a major source of
> +      # nondeterminism.
> +      find "$outputBase/external" -name '.git' -type d -exec rm -rf {} '+'
> +
> +      # Convert symbolic links to relative ones
> +      ( cd "$outputBase/external" && symlinks -cr . )

It's mentioned in the online manpage [here](https://linux.die.net/man/8/symlinks):

```
-c      convert absolute links (within the same filesystem) to relative links.
        This permits links to maintain their validity regardless of the mount
        point used for the filesystem -- a desirable setup in most cases. This
        option also causes any messy links to be cleaned up, and, if -s was
        also specified, then lengthy links are also shortened. Links affected
        by -c are prefixed with changed in the output.  
```
