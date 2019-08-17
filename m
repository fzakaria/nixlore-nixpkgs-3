From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glusterfs: 4.0 -> 6.5
Date: Sat, 17 Aug 2019 13:06:44 +0000
Message-ID: <66736.rc314946629@nixpkgs.nixlore.dev>
In-Reply-To: <66736.rc314946197@nixpkgs.nixlore.dev>
References: <66736@nixpkgs.nixlore.dev> <66736.rc314946197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66736#discussion_r314946629
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/glusterfs/default.nix b/pkgs/tools/filesystems/glusterfs/default.nix
> @@ -69,17 +69,6 @@ rec {
> [...]
>  
> -  patches = [
> -    # Remove when https://bugzilla.redhat.com/show_bug.cgi?id=1450546 is fixed
> -    ./glusterfs-use-PATH-instead-of-hardcodes.patch
> -    # Remove when https://bugzilla.redhat.com/show_bug.cgi?id=1450593 is fixed
> -    ./glusterfs-python-remove-find_library.patch
> -    # Remove when https://bugzilla.redhat.com/show_bug.cgi?id=1489610 is fixed
> -    ./glusterfs-fix-bug-1489610-glusterfind-var-data-under-prefix.patch

Just make sure I understand the bug correctly: When you run glusterd (and run actions such as creating volumes) it would crash because it would try to write to the nix store instead of /var.

If that is the case, then yes, the bug is fixed now.
