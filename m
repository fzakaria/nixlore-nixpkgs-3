From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cfitsio: add Darwin support
Date: Fri, 01 Jun 2018 09:17:46 +0000
Message-ID: <41254.rc192340670@nixpkgs.nixlore.dev>
In-Reply-To: <41254.rc192211746@nixpkgs.nixlore.dev>
References: <41254@nixpkgs.nixlore.dev> <41254.rc192211746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41254#discussion_r192340670
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cfitsio/darwin-rpath-universal.patch b/pkgs/development/libraries/cfitsio/darwin-rpath-universal.patch
> @@ -0,0 +1,21 @@
> [...]
> +-            ;;
> +-        *)
> +-            # Build 'Universal' binaries (i386 & x86_64 architectures) and
> +-            # use rpath token on Darwin 10.x or newer:
> +-            SHLIB_LD="$CC -dynamiclib $C_UNIV_SWITCH -headerpad_max_install_names -install_name @rpath/lib\${PACKAGE}.\${CFITSIO_SONAME}\${SHLIB_SUFFIX} -compatibility_version \${CFITSIO_SONAME} -current_version \${CFITSIO_SONAME}.\${CFITSIO_MAJOR}.\${CFITSIO_MINOR}"
> +-            ;;
> +-    esac
> ++    SHLIB_LD="$CC -dynamiclib -install_name ${out}/lib\${PACKAGE}.\${CFITSIO_SONAME}\${SHLIB_SUFFIX} -compatibility_version \${CFITSIO_SONAME} -current_version \${CFITSIO_SONAME}.\${CFITSIO_MAJOR}.\${CFITSIO_MINOR}"

You're right, thanks for noticing. Fixed with 73bc473.
