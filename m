From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: upgrade QGIS to 3.10.2
Date: Wed, 29 Jan 2020 09:34:04 +0000
Message-ID: <78755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78755
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both, [nixos-19.09](https://nixos.org/nixos/packages.html?attr=qgis&channel=nixos-19.09&query=qgis) and [nixos-unstable currently ship QGIS 3.10.**1**](https://nixos.org/nixos/packages.html?attr=qgis&channel=nixos-unstable&query=qgis).

In their blog Post ["Public Service Announcement: Update to the latest point release now"](http://blog.qgis.org/2020/01/24/public-service-announcement-update-to-the-latest-point-release-now/), the QGIS core developers recommend all QGIS 3.10.x users to update to QGIS 3.10.**2** as soon as possible:

> QGIS users who have adopted the 3.10 version when initially released at the end of October 2019 have likely noticed a sharp drop in reliability. The underlying issues have now been addressed in 3.10.2, all users are advised to update *now*.

Some of the fixes were in QGIS itself, some in the underlying libraries GDAL/OGR and PROJ. So these should be upgraded as well:

> When QGIS 3.10 was first released in the end of October 2019, a pair of libraries – namely GDAL and PROJ – were updated to their next-generation versions. [...]
>
> The update of these crucial libraries led to a number of regressions. While we expected some issues to arise, the seriousness of the disruption caught us off guard. Yet, it was also somewhat inevitable: QGIS is the first large GIS project to expose these next-generation libraries to the masses. The large number of QGIS users across the globe were essentially stress testing both new code within QGIS as well as the libraries themselves.

("next-generation versions" probably refers to a change in the major versions.)

The versions that should be used are

* GDAL/OGR 3.0.3
* PROJ 6.3.0

as I've figured out in [my [QGIS-Developer] mailing list post here](https://lists.osgeo.org/pipermail/qgis-developer/2020-January/060056.html).

Both nixos-19.09 and nixos-unstable currently ship PROJ 6.1.1 and GDAL/OGR 3.0.1.

Thus, I see the following things to do:

- [x] `gdal`: 3.0.1 -> 3.0.3 on `master` (PR #78774)
- [x] `proj`: 6.1.1 -> 6.3.0 on `master` (PR #83317)
- [x] `qgis`: 3.10.1 -> 3.10.2 on `master` (PR #83317)

- [x] `gdal`: 3.0.1 -> 3.0.3 on `release-19.09` (PR #79257)
- [ ] `proj`: 6.1.1 -> 6.3.0 on `release-19.09`
- [ ] `qgis`: 3.10.1 -> 3.10.2 on `release-19.09`

/cc qgis maintainer @lsix
/cc gdal maintainer @MarcWeber
/cc proj maintainer @vbgl

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78755
