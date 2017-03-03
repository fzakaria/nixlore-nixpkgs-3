From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx: fix fcitx-qt5 attribute path
Date: Fri, 03 Mar 2017 13:25:22 +0000
Message-ID: <23411.c283951857@nixpkgs.nixlore.dev>
In-Reply-To: <23411@nixpkgs.nixlore.dev>
References: <23411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23411#issuecomment-283951857
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does fcitx-qt5 provide any shared objects besides a plugin? If not, it should be moved out of `libsForQt5` into the top level because it only needs to be built with the latest Qt version. (Qt plugin ABIs are backward-compatible.)
