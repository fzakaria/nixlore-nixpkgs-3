From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] amazon-image: use NTP provided by the hypervisor
Date: Thu, 30 Nov 2017 03:49:41 +0000
Message-ID: <32188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32188
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See http://docs.aws.amazon.com/AWSEC2/latest/UserGuide/set-time.html for more information.

Fixes #32187

I don't feel strongly on whether to backport to 17.09. @globin @fpletz?

###### Motivation for this change

This allows our AWS AMI to work seamlessly with correct time even when started in a VPC with no internet connectivity.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32188
base-commit: 9a4cd4033791d27c5d09b5af173843008310850a
