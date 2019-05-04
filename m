From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] deepin: update packages
Date: Sat, 04 May 2019 21:12:10 +0000
Message-ID: <60926.rc280995412@nixpkgs.nixlore.dev>
In-Reply-To: <60926.rc280989030@nixpkgs.nixlore.dev>
References: <60926@nixpkgs.nixlore.dev> <60926.rc280989030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60926#discussion_r280995412
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/dtkcore/default.nix b/pkgs/desktops/deepin/dtkcore/default.nix
> @@ -3,41 +3,39 @@
> [...]
>      gsettings-qt
>    ];
>  
>    postPatch = ''
> -    # Only define QT_HOST_DATA if it is empty
> -    sed '/QT_HOST_DATA=/a }' -i src/dtk_module.prf
> -    sed '/QT_HOST_DATA=/i isEmpty(QT_HOST_DATA) {' -i src/dtk_module.prf
> +    searchHardCodedPaths  # debugging

I think it's a good idea too, but maybe it's distracting when it's against binary's

For example with `dtkcore`
```
----------- looking for command invocations
----------- looking for hard coded paths
/nix/store/px60s5qx2sb78p0333qr7cn8hnahwl6r-dtkcore-2.0.12.1/lib/libdtkcore.so.2.0.6:u�H�H�1H�H;��tHH;Y�tWH;P�u�H�u����[���H�QH�����H�QH������H�u���f.�H�u���f�USH�H��t=H��H�5C�H��H���������u
                              H�H��[]�f�H�H��H��[]�����1���@ATUI��SH�͉�H��������x#��u+����H��1�L��D$
                   ������D$
                           ��H��[]A\���
                                       u���H�U�������H�H��/etc/deepin-versionVersionTypeEditionCopyrightDesktopProfessionalPRETTY_NAME=VERSION_ID=/etc/os-release/usr/lib/os-releaseDISTRIB_DESCRIPTION=DISTRIB_RELEASE=DISTRIB_ID=/etc/lsb-releasedeepindebianarchcentosfedoralinuxmintmanjaroopensusesailfishosubuntu/proc/cpuinfomodel name-Jlpb-oNAME,KNAME,PKNAME,SIZElsblkblockdevicespknamesizeX���������������0��������������������p����������������������P�����������������������������������X���������������0��������������������p����������������������P��N3Dtk4Core7DObjectEN3Dtk4Core14DObjectPrivateEN3Dtk4Core22DAbstractUnitFormatterEN3Dtk4Core18DTimeUnitFormatterE����d����h����m����s�?�-���q=�C��l��m��m���l���l������TB����GB����MB����KB����BN3Dtk4Core18DDiskSizeFormatterESt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EESt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EESt19_Sp_make_shared_tagSt23_
```
