From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Error_updating_nix_store_on_NFS:_removing_extended_attribut?= =?utf-8?q?e_=E2=80=98system.nfs4=5Facl=E2=80=99?=
Date: Mon, 12 Mar 2018 18:50:59 +0000
Message-ID: <29778.c372422881@nixpkgs.nixlore.dev>
In-Reply-To: <29778@nixpkgs.nixlore.dev>
References: <29778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29778#issuecomment-372422881
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobiasBora If you are willing to compile it manually, you can apply the patch supplied by phi-gamma. I've had success with that solution.
After bootstrapping, the following `.config/nixpkgs/config.nix` might be what you need:
```
{ 
  packageOverrides = pkgs: {
    nix = pkgs.nix.overrideAttrs(oldAttrs: {
      prePatch = ''
        substituteInPlace src/libstore/local-store.cc \
          --replace '(eaName == "security.selinux")' \
                    '(eaName == "security.selinux" || eaName == "system.nfs4_acl")'
      '';
    });
  };
}
```
