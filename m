From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_legacy_340: Remove unneeded/failing patch
Date: Tue, 04 Dec 2018 10:23:44 +0000
Message-ID: <51457.c444049500@nixpkgs.nixlore.dev>
In-Reply-To: <51457@nixpkgs.nixlore.dev>
References: <51457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51457#issuecomment-444049500
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had no idea what the patch was for as well, and did not look into it much when I updated to 340.107 as I wrongly interpreted the condition to be kernel `<4.14` instead of `<=4.14`

I can confirm that the patch is now indeed integrated in upstream 340.107, with nvidia's direct intention to fix the issue for which the patch was created. To quote:
```
        drm_legacy_pci_init)
            #
            # Determine if drm_legacy_pci_init() is present. drm_pci_init() was
            # deprecated and renamed to drm_legacy_pci_init by:
            #
            #  2017-05-24  10631d724deff712343d96dd3017cd323349f761
            #
            CODE="
            #include <drm/drmP.h>

            void conftest_drm_legacy_pci_init(void) {
                drm_legacy_pci_init();
            }"

            compile_check_conftest "$CODE" "NV_DRM_LEGACY_PCI_INIT_PRESENT" "" "functions"
        ;;
```
