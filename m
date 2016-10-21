From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Fri, 21 Oct 2016 20:09:17 +0000
Message-ID: <16540.rc84536161@nixpkgs.nixlore.dev>
In-Reply-To: <16540.patch.fc1f6f55ea6c@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.patch.fc1f6f55ea6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r84536161
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/platform.nix b/pkgs/development/tools/xcbuild/platform.nix
> @@ -0,0 +1,578 @@
> [...]
> +        };
> +        ProductReference = {
> +            FileType = "compiled.mach-o.executable";
> +            Name = "$(EXECUTABLE_NAME)";
> +            IsLaunchable = "YES";
> +        };
> +    }
> +    {   Type = "PackageType";

Quick thought: are these mostly replicated from the upstream xcbuild repository, or are you customizing them a bunch? My fear is that as they improve upstream, we'll be stuck with old copies of them. One possibility that occurred to me is that for some of these that are mostly defined by us, we use `plutil` from JSON, and for others, we use `PlistBuddy` (also included in `xcbuild` iirc) to modify the upstream spec files (thus storing more of a diff on our side than a replica of it).

Does that make sense? I don't know enough about the content of these files to know if we'd still end up with large diffs, but whenever I see a lot of code I try to get rid of (the need for) it 😄
