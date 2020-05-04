From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Add basic test
Date: Mon, 04 May 2020 20:40:01 +0000
Message-ID: <85029.c623693382@nixpkgs.nixlore.dev>
In-Reply-To: <85029@nixpkgs.nixlore.dev>
References: <85029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85029#issuecomment-623693382
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli Just added a new commit addressing the feedback.  I also got rid of `SYSTEMD_RELAX_ESP_CHECKS` by instead adding a link for `/dev/block/254:2` so systemd-boot can detect the ESP partition and properly set up the vars needed for EFI boot.  (It was also needed for the tests I've been working on for secure boot).

I can squash these commits before merging if you'd like.
