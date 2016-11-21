From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: S3 backed AMIs only have 2GB for root partition
Date: Mon, 21 Nov 2016 09:43:45 +0000
Message-ID: <20596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20596
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since ab0ddac8f97cc7e05fe2e9376a47ddb3e6db3554 EBS and S3 backed AMIs have only 2GB for root partition.

For EBS that's fine since it's indeed can be resized, but that's not possible for S3. If you want to deploy something to the instance it will run out of disk space.

I propose we always create 8GB images, but use `qemu-img resize` to scale them down for EBS/HVM type.

cc @edolstra @rbvermaa

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20596
