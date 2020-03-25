From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-babel: 0.12.2 -> 1.0.0
Date: Wed, 25 Mar 2020 13:30:12 +0000
Message-ID: <83314.c603840031@nixpkgs.nixlore.dev>
In-Reply-To: <83314@nixpkgs.nixlore.dev>
References: <83314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83314#issuecomment-603840031
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of running ``nixpkgs-review pr 83314``:
```
https://github.com/NixOS/nixpkgs/pull/83314
6 package failed to build:
apache-airflow python37Packages.flask-appbuilder python38Packages.apache-airflow python38Packages.flask-appbuilder sage sageWithDoc

6 package built:
python27Packages.flask-babel python27Packages.ihatemoney python37Packages.flask-babel python37Packages.ihatemoney python38Packages.flask-babel python38Packages.ihatemoney
```
* ``flask-appbuilder`` is fixed in follow-up #83315 
* ``apache-airflow`` is in pretty bad shape due to pinning too many requirements. See [my previous comments](https://github.com/NixOS/nixpkgs/pull/83192#issuecomment-603496776) and attempts to fix [dr-pr-colorlog fix branch](https://github.com/drewrisinger/nixpkgs/commits/dr-pr-python-colorlog-fix)
* Looking into sage now. Might just be an unpin fix, TBD. Long build :\
