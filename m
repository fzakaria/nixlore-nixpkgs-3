From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add "dm-snapshot" to kernelModules?
Date: Tue, 20 Feb 2018 20:37:02 +0000
Message-ID: <33646.c367110855@nixpkgs.nixlore.dev>
In-Reply-To: <33646@nixpkgs.nixlore.dev>
References: <33646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33646#issuecomment-367110855
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Step 1, LVM detection. Here is an idea: ```test $(lsblk -n -o TYPE $(findmnt -n -o SOURCE /)) = lvm && echo "is lvm"```. (Is there a better way?)

Step 2. update nixos-generate-config.
