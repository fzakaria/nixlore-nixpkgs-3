From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bwsyncandshare: init at 11.6.703
Date: Tue, 22 May 2018 23:47:09 +0000
Message-ID: <39085.rc190087170@nixpkgs.nixlore.dev>
In-Reply-To: <39085.patch.b2ccd21a3f5c@nixpkgs.nixlore.dev>
References: <39085@nixpkgs.nixlore.dev> <39085.patch.b2ccd21a3f5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39085#discussion_r190087170
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/bwsyncandshare/default.nix b/pkgs/applications/networking/bwsyncandshare/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "bwSyncAndShare-${version}";
> +  version = "11.6.703";
> +
> +  src = fetchurl {
> +    # No version-numbered tarball available, only a "Latest" version.
> +    # This will break whenever a new version is published.
> +    url = https://download.bwsyncandshare.kit.edu/clients/bwSyncAndShare_Latest_Linux.tar.gz;

I think the policy is to not include packages without stable sources.

That said, their [copyright page](https://bwsyncandshare.kit.edu/imprint/imprint.html) says:

> Weiterverbreitung, auch in Auszügen, für pädagogische, wissenschaftliche oder private Zwecke ist unter Angabe der Quelle gestattet (sofern nicht anders an der entsprechenden Stelle ausdrücklich angegeben).

I think this means that we can mirror the package ourselves, and mark it as `licenses.unfreeRedistributable` instead.
